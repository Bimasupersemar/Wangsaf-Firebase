<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Chat Dashboard</title>
    @vite('resources/css/app.css') {{-- Tailwind dari Breeze --}}
</head>
<body class="bg-gray-100 font-sans">
    @include('layouts.navigation') {{-- Navbar default Breeze --}}
    <main>
        @yield('content')
    </main>
</body>
</html>
