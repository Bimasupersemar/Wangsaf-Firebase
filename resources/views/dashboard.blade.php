@extends('layouts.app')

@section('content')
<div class="container mx-auto px-4 py-6">
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4">

        {{-- Sidebar Kontak --}}
        <div class="bg-white rounded-xl shadow p-4 md:col-span-1">
            <h2 class="text-lg font-semibold mb-3">Kontak</h2>
            <ul class="space-y-2">
                @foreach ($users as $user)
                    <li>
                        <a href="{{ route('dashboard', ['user' => $user->id]) }}"
                           class="block px-4 py-2 rounded-lg {{ request('user') == $user->id ? 'bg-blue-100 text-blue-700 font-semibold' : 'hover:bg-gray-100' }}">
                            {{ $user->name }}
                        </a>
                    </li>
                @endforeach
            </ul>
        </div>

        {{-- Chat Area --}}
        <div class="bg-white rounded-xl shadow p-4 md:col-span-3 min-h-[400px]">
            @if ($selectedUser)
                <h2 class="text-lg font-semibold mb-3">Chat dengan {{ $selectedUser->name }}</h2>

                {{-- Riwayat Chat --}}
                <div class="h-72 overflow-y-auto space-y-2 mb-4 border p-3 rounded bg-gray-50">
                    @forelse ($messages as $msg)
                        <div class="flex {{ $msg->from->id === auth()->id() ? 'justify-end' : 'justify-start' }}">
                            <div class="max-w-[70%] px-4 py-2 rounded-xl text-sm
                                {{ $msg->from->id === auth()->id() ? 'bg-blue-500 text-white' : 'bg-gray-200 text-gray-800' }}">
                                <span class="block font-semibold text-xs mb-1">{{ $msg->from->name }}</span>
                                {{ $msg->message }}
                            </div>
                        </div>
                    @empty
                        <p class="text-gray-500 text-sm">Belum ada pesan.</p>
                    @endforelse
                </div>

                {{-- Form Kirim --}}
                <form method="POST" action="{{ route('chat.send') }}" class="flex items-center gap-2">
                    @csrf
                    <input type="hidden" name="to_user_id" value="{{ $selectedUser->id }}">
                    <input type="text" name="message" placeholder="Tulis pesan..."
                           class="w-full border rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring focus:ring-blue-300" required>
                    <button type="submit"
                            class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 text-sm">
                        Kirim
                    </button>
                </form>
            @else
                <p class="text-gray-500">Pilih kontak untuk mulai chat.</p>
            @endif
        </div>
    </div>
</div>
@endsection
