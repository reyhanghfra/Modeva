<?php

namespace Tests\Feature;

use App\Models\Category;
use App\Models\Product;
use App\Models\ProductVariant;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class CartTest extends TestCase
{
    use RefreshDatabase;

    private function variant(int $stock = 5, bool $active = true): ProductVariant
    {
        $category = Category::create(['name' => 'Pakaian', 'is_active' => true]);
        $product = Product::create([
            'category_id' => $category->id,
            'sku' => 'MDV-CART-1',
            'name' => 'Dress Linen',
            'brand' => 'Kala Studio',
            'description' => 'x',
            'price' => 459000,
            'is_active' => $active,
        ]);

        return $product->variants()->create(['color' => 'Taupe', 'size' => 'M', 'stock' => $stock]);
    }

    public function test_add_to_cart_and_view_summary(): void
    {
        $v = $this->variant();

        $this->post(route('cart.store'), ['variant_id' => $v->id, 'quantity' => 2])
            ->assertRedirect(route('cart.index'))
            ->assertSessionHas('cart', [$v->id => 2]);

        $this->get(route('cart.index'))->assertOk()
            ->assertSee('Dress Linen')
            ->assertSee('Taupe · M')
            ->assertSee('Rp918.000');
    }

    public function test_quantity_is_clamped_to_stock(): void
    {
        $v = $this->variant(3);

        $this->post(route('cart.store'), ['variant_id' => $v->id, 'quantity' => 2]);
        $this->post(route('cart.store'), ['variant_id' => $v->id, 'quantity' => 2])
            ->assertSessionHas('cart', [$v->id => 3]);
    }

    public function test_rejects_inactive_product_and_out_of_stock_variant(): void
    {
        $inactive = $this->variant(5, false);
        $this->post(route('cart.store'), ['variant_id' => $inactive->id, 'quantity' => 1])->assertNotFound();

        $inactive->product->update(['is_active' => true]);
        $inactive->update(['stock' => 0]);
        $this->post(route('cart.store'), ['variant_id' => $inactive->id, 'quantity' => 1])
            ->assertSessionHasErrors('quantity');
    }

    public function test_update_clamps_and_destroy_removes_item(): void
    {
        $v = $this->variant(5);

        $this->withSession(['cart' => [$v->id => 1]])
            ->patch(route('cart.update', $v), ['quantity' => 99])
            ->assertSessionHas('cart', [$v->id => 5]);

        $this->delete(route('cart.destroy', $v))
            ->assertSessionMissing('cart.' . $v->id);
    }
}