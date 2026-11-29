<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Storage;

class SiteImageSeeder extends Seeder
{
    /**
     * Menyalin foto dummy dari database/seeders/images ke storage/app/public/site/dummy
     * lalu mengembalikan path-nya (yang disimpan ke database).
     *
     * Foto disalin (bukan dipakai langsung), sehingga saat admin mengganti
     * atau menghapus foto, file asli di folder seeders tidak ikut terhapus.
     */
    public static function publish(string $relative): ?string
    {
        $source = database_path('seeders/images/' . $relative);

        if (! File::exists($source)) {
            return null;
        }

        $target = 'site/dummy/' . $relative;

        if (! Storage::disk('public')->exists($target)) {
            Storage::disk('public')->put($target, File::get($source));
        }

        return $target;
    }

    public function run(): void
    {
        $settings = [
            'hero' => 'beranda/banner-utama.jpg',
            'promo' => 'beranda/banner-promo.jpg',
        ];

        foreach ($settings as $key => $relative) {
            if ($path = self::publish($relative)) {
                DB::table('site_settings')->updateOrInsert(['key' => $key], ['value' => $path]);
            }
        }
    }
}
