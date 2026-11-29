<?php

namespace Tests\Feature;

use App\Models\Category;
use App\Models\Order;
use App\Models\Product;
use App\Models\ProductVariant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class CheckoutTest extends TestCase
{
    use RefreshDatabase;

    private function variant(int $stock = 5): ProductVariant
    {
        $category = Category::create(['name' => 'Pakaian', 'is_active' => true]);
        $product = Product::create([
            'category_id' => $category->id,
            'sku' => 'MDV-CO-1',
            'name' => 'Dress Linen',
            'brand' => 'Kala Studio',
            'description' => 'x',
            'price' => 459000,
            'is_active' => true,
        ]);

        return $product->variants()->create(['color' => 'Taupe', 'size' => 'M', 'stock' => $stock]);
    }

    private function pelanggan(): User
    {
        return User::factory()->create(['role' => 'pelanggan', 'is_active' => true]);
    }

    private function payload(array $override = []): array
    {
        return array_merge([
            'name' => 'Anindya Putri',
            'phone' => '0812-3456-7890',
            'address' => 'Jl. Dago Asri No. 12, Bandung 40135',
            'courier' => 'jne',
        ], $override);
    }

    public function test_guest_goes_to_login_and_empty_cart_goes_to_cart(): void
    {
        $this->get(route('checkout.index'))->assertRedirect(route('login'));

        $this->actingAs($this->pelanggan())->get(route('checkout.index'))
            ->assertRedirect(route('cart.index'));
    }

    public function test_checkout_page_shows_form_and_totals(): void
    {
        $v = $this->variant();

        $this->actingAs($this->pelanggan())->withSession(['cart' => [$v->id => 1]])
            ->get(route('checkout.index'))
            ->assertOk()
            ->assertSee('Data Pengiriman')
            ->assertSee('JNE Reguler')
            ->assertSee('Rp459.000')
            ->assertSee('Transfer Bank');
    }

    public function test_place_order_creates_order_items_shipment_and_updates_stock(): void
    {
        $user = $this->pelanggan();
        $v = $this->variant(5);

        $response = $this->actingAs($user)->withSession(['cart' => [$v->id => 2]])
            ->post(route('checkout.store'), $this->payload(['courier' => 'jnt']));

        $order = Order::firstOrFail();
        $response->assertRedirect(route('pelanggan.payments.show', $order->order_number));
        $response->assertSessionMissing('cart');

        $this->assertSame($user->id, $order->user_id);
        $this->assertSame(2 * 459000 + 16000, $order->total);
        $this->assertSame(Order::STATUS_MENUNGGU_PEMBAYARAN, $order->status);
        $this->assertDatabaseHas('order_items', [
            'order_id' => $order->id, 'product_name' => 'Dress Linen', 'quantity' => 2, 'subtotal' => 918000,
        ]);
        $this->assertDatabaseHas('shipments', ['order_id' => $order->id, 'courier' => 'J&T Express']);
        $this->assertSame(3, $v->fresh()->stock);
    }

    public function test_invalid_input_and_insufficient_stock_are_rejected(): void
    {
        $user = $this->pelanggan();
        $v = $this->variant(1);

        $this->actingAs($user)->withSession(['cart' => [$v->id => 1]])
            ->post(route('checkout.store'), $this->payload(['courier' => 'x', 'name' => '']))
            ->assertSessionHasErrors(['courier', 'name']);

        $v->update(['stock' => 0]);

        $this->actingAs($user)->withSession(['cart' => [$v->id => 1]])
            ->post(route('checkout.store'), $this->payload())
            ->assertSessionHasErrors('cart');

        $this->assertDatabaseCount('orders', 0);
    }
}