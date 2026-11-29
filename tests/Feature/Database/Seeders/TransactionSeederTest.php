<?php

namespace Tests\Feature\Database\Seeders;

use App\Models\Order;
use App\Models\User;
use Database\Seeders\DatabaseSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class TransactionSeederTest extends TestCase
{
    use RefreshDatabase;

    public function test_database_seeder_creates_at_least_30_transactions_and_three_roles(): void
    {
        $this->seed(DatabaseSeeder::class);

        $this->assertGreaterThanOrEqual(30, Order::count());

        foreach (['admin', 'petugas', 'pelanggan'] as $role) {
            $this->assertTrue(User::where('role', $role)->exists(), "Akun {$role} tidak ada.");
        }
    }

    public function test_every_seeded_transaction_has_items_and_a_valid_total(): void
    {
        $this->seed(DatabaseSeeder::class);

        Order::with('items')->get()->each(function (Order $order): void {
            $this->assertGreaterThan(0, $order->items->count(), "{$order->order_number} tanpa item.");
            $this->assertSame((int) $order->items->sum('subtotal'), (int) $order->total);
        });
    }

    public function test_seeding_twice_does_not_duplicate_transactions(): void
    {
        $this->seed(DatabaseSeeder::class);
        $first = Order::count();

        $this->seed(DatabaseSeeder::class);

        $this->assertSame($first, Order::count());
    }
}