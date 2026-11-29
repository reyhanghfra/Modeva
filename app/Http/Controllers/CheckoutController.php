<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\ProductVariant;
use App\Models\Shipment;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Illuminate\View\View;

class CheckoutController extends Controller
{
    private const COURIERS = [
        'jne' => ['name' => 'JNE Reguler', 'eta' => 'Estimasi 2–3 hari kerja', 'fee' => 18000],
        'jnt' => ['name' => 'J&T Express', 'eta' => 'Estimasi 2–4 hari kerja', 'fee' => 16000],
        'lion' => ['name' => 'Lion Parcel', 'eta' => 'Estimasi 3–5 hari kerja', 'fee' => 14000],
    ];

    public function index(Request $request): View|RedirectResponse
    {
        $lines = CartController::lines($request);

        if ($lines->isEmpty()) {
            return redirect()->route('cart.index');
        }

        return view('checkout.index', [
            'user' => $request->user()->load('customer'),
            'couriers' => self::COURIERS,
            'subtotal' => $lines->sum(fn ($l) => (int) $l['variant']->product->price * $l['quantity']),
        ]);
    }

    public function store(Request $request): RedirectResponse
    {
        $cart = $request->session()->get('cart', []);

        if (! $cart) {
            return redirect()->route('cart.index');
        }

        $data = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'phone' => ['required', 'string', 'regex:/^[0-9+\-\s]{8,25}$/'],
            'address' => ['required', 'string', 'min:10', 'max:500'],
            'courier' => ['required', Rule::in(array_keys(self::COURIERS))],
        ], [
            'required' => ':attribute wajib diisi.',
            'min' => ':attribute minimal :min karakter.',
            'max' => ':attribute maksimal :max karakter.',
            'phone.regex' => 'Nomor WhatsApp tidak valid.',
            'courier.in' => 'Pilih kurir pengiriman.',
        ], [
            'name' => 'Nama lengkap',
            'phone' => 'Nomor WhatsApp',
            'address' => 'Alamat pengiriman',
            'courier' => 'Kurir',
        ]);

        $courier = self::COURIERS[$data['courier']];

        $order = DB::transaction(function () use ($request, $data, $cart, $courier) {
            // Kunci varian agar stok tidak terjual ganda
            $variants = ProductVariant::with('product')->whereIn('id', array_keys($cart))
                ->lockForUpdate()->get()->keyBy('id');
            $subtotal = 0;

            foreach ($cart as $id => $qty) {
                $v = $variants->get($id);

                if (! $v || ! $v->product->is_active || $v->stock < $qty) {
                    throw ValidationException::withMessages([
                        'cart' => 'Stok salah satu produk berubah. Silakan periksa kembali keranjang Anda.',
                    ]);
                }

                $subtotal += (int) $v->product->price * $qty;
            }

            $order = Order::create([
                'order_number' => 'MDV-' . now()->format('ymd') . Str::upper(Str::random(4)),
                'user_id' => $request->user()->id,
                'shipping_address' => "{$data['name']}\n{$data['phone']}\n{$data['address']}",
                'total' => $subtotal + $courier['fee'],
                'status' => Order::STATUS_MENUNGGU_PEMBAYARAN,
            ]);

            foreach ($cart as $id => $qty) {
                $v = $variants[$id];
                $order->items()->create([
                    'product_id' => $v->product_id,
                    'product_name' => $v->product->name,
                    'variant' => "{$v->color} · {$v->size}",
                    'quantity' => $qty,
                    'price' => (int) $v->product->price,
                    'subtotal' => (int) $v->product->price * $qty,
                ]);
                $v->decrement('stock', $qty);
            }

            Shipment::create(['order_id' => $order->id, 'courier' => $courier['name']]);

            return $order;
        });

        $request->session()->forget('cart');

        return redirect()->route('pelanggan.payments.show', $order->order_number)
            ->with('success', 'Pesanan berhasil dibuat. Silakan lakukan pembayaran.');
    }
}