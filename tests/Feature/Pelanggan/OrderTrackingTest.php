<?php

namespace Tests\Feature\Pelanggan;

use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Shipment;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OrderTrackingTest extends TestCase
{
    use RefreshDatabase;

    private function makeOrder(User $user, string $number, string $status): Order
    {
        return Order::create([
            'order_number' => $number,
            'user_id' => $user->id,
            'shipping_address' => 'Jl. Contoh No. 1',
            'total' => 500000,
            'status' => $status,
        ]);
    }

    private function pelanggan(): User
    {
        return User::factory()->create(['role' => 'pelanggan', 'is_active' => true]);
    }

    public function test_pelanggan_sees_tracking_for_latest_order(): void
    {
        $me = $this->pelanggan();
        $order = $this->makeOrder($me, 'MDV-1', Order::STATUS_DIKIRIM);
        OrderItem::create([
            'order_id' => $order->id, 'product_id' => null, 'product_name' => 'Aruna Linen Blazer',
            'variant' => 'Oat / M', 'quantity' => 1, 'price' => 500000, 'subtotal' => 500000,
        ]);
        Shipment::create(['order_id' => $order->id, 'courier' => 'JNE Reguler', 'tracking_number' => 'JNE123', 'shipped_at' => now()]);

        $this->actingAs($me)->get(route('pelanggan.orders.history'))
            ->assertOk()
            ->assertSee('Lacak Pesanan')
            ->assertSee('MDV-1')
            ->assertSee('Aruna Linen Blazer')
            ->assertSee('JNE Reguler')
            ->assertSee('JNE123');
    }

    public function test_pelanggan_cannot_view_another_users_order(): void
    {
        $other = $this->pelanggan();
        $this->makeOrder($other, 'MDV-9', Order::STATUS_DIPROSES);

        $this->actingAs($this->pelanggan())
            ->get(route('pelanggan.orders.history', ['order' => 'MDV-9']))
            ->assertNotFound();
    }

    public function test_empty_state_and_guest_redirect(): void
    {
        $this->actingAs($this->pelanggan())->get(route('pelanggan.orders.history'))
            ->assertOk()->assertSee('Belum ada pesanan');

        auth()->logout();
        $this->get(route('pelanggan.orders.history'))->assertRedirect(route('login'));
    }
}