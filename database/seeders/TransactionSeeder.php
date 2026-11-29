<?php

namespace Database\Seeders;

use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Shipment;
use App\Models\User;
use Illuminate\Database\Seeder;

/**
 * Seeder 30 transaksi contoh (data fiktif) dengan status bervariasi
 * dan tanggal tersebar selama 45 hari terakhir.
 *
 * Harus dijalankan SETELAH UserSeeder dan ProductSeeder,
 * dan SEBELUM PaymentSeeder (agar pembayaran ikut dibuat).
 * Aman dijalankan berulang (idempotent) lewat nomor pesanan MDV-TRX-xxx.
 */
class TransactionSeeder extends Seeder
{
    public const TOTAL = 30;

    private const COURIERS = ['JNE', 'J&T Express', 'SiCepat', 'AnterAja'];

    /**
     * Komposisi status (total 30). Pesanan selesai dibuat paling banyak
     * agar laporan penjualan berisi data.
     *
     * @return array<int, string>
     */
    private function statusPlan(): array
    {
        $plan = [
            Order::STATUS_SELESAI => 14,
            Order::STATUS_DIKIRIM => 4,
            Order::STATUS_DIPROSES => 4,
            Order::STATUS_VERIFIKASI_PEMBAYARAN => 3,
            Order::STATUS_MENUNGGU_PEMBAYARAN => 3,
            Order::STATUS_DIBATALKAN => 2,
        ];

        $statuses = [];
        foreach ($plan as $status => $count) {
            for ($i = 0; $i < $count; $i++) {
                $statuses[] = $status;
            }
        }

        // Urutan deterministik namun bercampur: ambil selang-seling.
        $mixed = [];
        $step = 7; // 7 dan 30 saling prima, jadi semua indeks terpakai tepat sekali
        for ($i = 0; $i < self::TOTAL; $i++) {
            $mixed[$i] = $statuses[($i * $step) % self::TOTAL];
        }

        return $mixed;
    }

    public function run(): void
    {
        $customers = User::where('role', 'pelanggan')
            ->where('is_active', true)
            ->orderBy('id')
            ->get();

        $products = Product::with('variants')->orderBy('id')->get();

        if ($customers->isEmpty() || $products->isEmpty()) {
            return;
        }

        $mainCustomer = $customers->firstWhere('email', 'pelanggan@modeva.test');
        $statuses = $this->statusPlan();

        for ($i = 0; $i < self::TOTAL; $i++) {
            // 3 pesanan pertama untuk pelanggan@modeva.test (akun uji di README)
            $customer = ($i < 3 && $mainCustomer)
                ? $mainCustomer
                : $customers[$i % $customers->count()];

            $status = $statuses[$i];

            // Tanggal tersebar dari 44 hari lalu sampai hari ini
            $daysAgo = 44 - (int) round($i * 44 / (self::TOTAL - 1));
            $createdAt = now()->subDays($daysAgo)->setTime(8 + (($i * 5) % 12), ($i * 11) % 60);

            $itemCount = 1 + ($i % 3);
            $items = [];
            $total = 0;

            for ($j = 0; $j < $itemCount; $j++) {
                $product = $products[($i + $j * 2) % $products->count()];
                $variant = $product->variants->isNotEmpty()
                    ? $product->variants[($i + $j) % $product->variants->count()]
                    : null;

                $quantity = 1 + (($i + $j) % 3);
                $price = (int) $product->price;

                $items[] = [
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'variant' => $variant ? "{$variant->color} · {$variant->size}" : null,
                    'quantity' => $quantity,
                    'price' => $price,
                    'subtotal' => $quantity * $price,
                ];

                $total += $quantity * $price;
            }

            $order = Order::updateOrCreate(
                ['order_number' => 'MDV-TRX-'.str_pad((string) ($i + 1), 3, '0', STR_PAD_LEFT)],
                [
                    'user_id' => $customer->id,
                    'shipping_address' => 'Jl. Contoh No. '.(10 + $i).', Karawang, Jawa Barat',
                    'total' => $total,
                    'status' => $status,
                ]
            );

            $order->created_at = $createdAt;
            $order->updated_at = $createdAt;
            $order->save();

            $order->items()->delete();
            foreach ($items as $item) {
                OrderItem::create($item + ['order_id' => $order->id]);
            }

            if (in_array($status, [Order::STATUS_DIKIRIM, Order::STATUS_SELESAI], true)) {
                $shippedAt = $createdAt->copy()->addDay()->min(now());
                $deliveredAt = $status === Order::STATUS_SELESAI
                    ? $createdAt->copy()->addDays(3)->min(now())
                    : null;

                Shipment::updateOrCreate(
                    ['order_id' => $order->id],
                    [
                        'courier' => self::COURIERS[$i % count(self::COURIERS)],
                        'tracking_number' => 'MDV'.str_pad((string) (700000 + $i), 8, '0', STR_PAD_LEFT),
                        'shipped_at' => $shippedAt,
                        'delivered_at' => $deliveredAt,
                    ]
                );
            }
        }
    }
}