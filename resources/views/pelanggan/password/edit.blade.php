@extends('layouts.customer')

@section('title', 'Ubah Password - Modeva')

@section('content')
<div class="max-w-xl mx-auto px-4 sm:px-6 py-10 sm:py-14 space-y-6">
    <div>
        <p class="uppercase tracking-[0.3em] text-xs font-semibold text-[#78716C]">Akun Saya</p>
        <h1 class="font-serif text-3xl sm:text-4xl font-semibold text-[#1C1917] mt-2">Ubah Password</h1>
        <p class="text-sm text-[#78716C] mt-2">Gunakan kata sandi yang panjang dan sulit ditebak.</p>
    </div>

    @if (session('success'))
        <div class="bg-emerald-50 text-emerald-800 text-sm p-3 rounded-xl">{{ session('success') }}</div>
    @endif

    <form method="POST" action="{{ route('pelanggan.password.update') }}" class="bg-white border border-[#EFECE6] rounded-3xl p-6 sm:p-8 space-y-5">
        @csrf
        @method('PUT')

        @foreach ([
            ['current_password', 'Password saat ini', 'current-password'],
            ['password', 'Password baru', 'new-password'],
            ['password_confirmation', 'Konfirmasi password baru', 'new-password'],
        ] as [$name, $label, $auto])
            <div class="space-y-1.5">
                <label for="{{ $name }}" class="block text-sm font-medium text-[#1C1917]">{{ $label }}</label>
                <input id="{{ $name }}" name="{{ $name }}" type="password" required autocomplete="{{ $auto }}"
                       class="block w-full px-4 py-2.5 text-sm rounded-xl border {{ $errors->has($name) ? 'border-rose-400' : 'border-[#EFECE6]' }} focus:outline-none focus:ring-1 focus:ring-[#222] focus:border-[#222]">
                @error($name)
                    <p class="text-xs text-rose-600 font-medium">{{ $message }}</p>
                @enderror
            </div>
        @endforeach

        <div class="flex items-center gap-3 pt-2">
            <button type="submit" class="px-7 py-3 rounded-full bg-[#222222] text-white text-sm font-medium hover:bg-black transition-colors">Simpan Password</button>
            <a href="{{ route('pelanggan.dashboard') }}" class="text-sm text-[#78716C] hover:text-[#1C1917]">Batal</a>
        </div>
    </form>
</div>
@endsection
