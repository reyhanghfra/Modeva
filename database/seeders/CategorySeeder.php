<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class CategorySeeder extends Seeder
{
    /**
     * Menjalankan database seeder kategori produk secara idempotent.
     */
    public function run(): void
    {
        $categories = [
            [
                'name' => 'Pakaian',
                'description' => 'Koleksi busana pria dan wanita: blazer, kemeja flanel, jeans, dan padu padan kasual premium.',
                'image' => 'kategori/pakaian.jpg',
            ],
            [
                'name' => 'Sepatu',
                'description' => 'Alas kaki bergaya minimalis: sneakers kulit putih, boots, dan sepatu harian yang nyaman.',
                'image' => 'kategori/sepatu.jpg',
            ],
            [
                'name' => 'Tas',
                'description' => 'Tas kulit premium dengan potongan rapi untuk kerja maupun acara santai.',
                'image' => 'kategori/tas.jpg',
            ],
        ];

        foreach ($categories as $data) {
            Category::updateOrCreate(
                ['name' => $data['name']],
                [
                    'name' => $data['name'],
                    'slug' => Str::slug($data['name']),
                    'description' => $data['description'],
                    'image' => SiteImageSeeder::publish($data['image']),
                    'is_active' => true,
                ]
            );
        }
    }
}
