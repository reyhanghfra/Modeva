<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $this->call(CategorySeeder::class);

        $categories = Category::query()->get()->keyBy('name');

        $products = [
            [
                'category' => 'Pakaian',
                'sku' => 'MDV-PAK-001',
                'name' => 'Blazer Wol Oversize',
                'brand' => 'Kala Studio',
                'description' => 'Blazer wol berpotongan oversize dengan dua kancing, nyaman untuk kerja maupun tampilan santai.',
                'price' => 895000,
                'image' => 'produk/blazer.jpg',
                'variants' => [
                    ['color' => 'Arang', 'size' => 'S', 'stock' => 6],
                    ['color' => 'Arang', 'size' => 'M', 'stock' => 9],
                    ['color' => 'Arang', 'size' => 'L', 'stock' => 3],
                ],
            ],
            [
                'category' => 'Pakaian',
                'sku' => 'MDV-PAK-002',
                'name' => 'Jeans Denim Lurus',
                'brand' => 'Arunika',
                'description' => 'Jeans denim potongan lurus dengan warna biru medium yang mudah dipadukan.',
                'price' => 525000,
                'image' => 'produk/jeans-biru.jpg',
                'variants' => [
                    ['color' => 'Biru', 'size' => '28', 'stock' => 7],
                    ['color' => 'Biru', 'size' => '30', 'stock' => 12],
                    ['color' => 'Biru', 'size' => '32', 'stock' => 0],
                ],
            ],
            [
                'category' => 'Pakaian',
                'sku' => 'MDV-PAK-003',
                'name' => 'Kemeja Flanel Kotak',
                'brand' => 'Nusantara Atelier',
                'description' => 'Kemeja flanel motif kotak hangat dengan saku dada, bisa dipakai sebagai outer.',
                'price' => 385000,
                'image' => 'produk/kemeja-flannel.jpg',
                'variants' => [
                    ['color' => 'Coklat', 'size' => 'S', 'stock' => 10],
                    ['color' => 'Coklat', 'size' => 'M', 'stock' => 8],
                    ['color' => 'Coklat', 'size' => 'L', 'stock' => 4],
                ],
            ],
            [
                'category' => 'Sepatu',
                'sku' => 'MDV-SPT-001',
                'name' => 'Boots Suede Coklat',
                'brand' => 'Lumen',
                'description' => 'Boots berbahan suede dengan sol tebal yang kuat, cocok untuk aktivitas harian.',
                'price' => 975000,
                'image' => 'produk/boots-coklat.jpg',
                'variants' => [
                    ['color' => 'Coklat', 'size' => '40', 'stock' => 5],
                    ['color' => 'Coklat', 'size' => '41', 'stock' => 6],
                    ['color' => 'Coklat', 'size' => '42', 'stock' => 2],
                ],
            ],
            [
                'category' => 'Sepatu',
                'sku' => 'MDV-SPT-002',
                'name' => 'Sneakers Kulit Putih',
                'brand' => 'Sora',
                'description' => 'Sneakers kulit putih minimalis yang serasi untuk gaya kasual maupun semi formal.',
                'price' => 745000,
                'image' => 'produk/sepatu-putih.jpg',
                'variants' => [
                    ['color' => 'Putih', 'size' => '38', 'stock' => 8],
                    ['color' => 'Putih', 'size' => '40', 'stock' => 11],
                    ['color' => 'Putih', 'size' => '42', 'stock' => 0],
                ],
            ],
            [
                'category' => 'Tas',
                'sku' => 'MDV-TAS-001',
                'name' => 'Tas Kulit Camel',
                'brand' => 'Kala Studio',
                'description' => 'Tas tangan kulit warna camel dengan penutup berkait emas dan tali panjang yang bisa dilepas.',
                'price' => 796000,
                'image' => 'produk/tas-kulit.jpg',
                'variants' => [
                    ['color' => 'Camel', 'size' => 'Satu Ukuran', 'stock' => 9],
                ],
            ],
        ];

        foreach ($products as $productData) {
            $product = Product::query()->updateOrCreate(
                ['sku' => $productData['sku']],
                [
                    'category_id' => $categories->get($productData['category'])->id,
                    'name' => $productData['name'],
                    'slug' => Str::slug($productData['name']),
                    'brand' => $productData['brand'],
                    'description' => $productData['description'],
                    'price' => $productData['price'],
                    'image' => SiteImageSeeder::publish($productData['image']),
                    'is_active' => true,
                ]
            );

            foreach ($productData['variants'] as $variantData) {
                $product->variants()->updateOrCreate(
                    [
                        'color' => $variantData['color'],
                        'size' => $variantData['size'],
                    ],
                    [
                        'stock' => $variantData['stock'],
                        'low_stock_threshold' => 5,
                    ]
                );
            }
        }
    }
}
