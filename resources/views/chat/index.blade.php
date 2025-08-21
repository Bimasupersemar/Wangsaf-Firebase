<h2>Chat dengan {{ $user->name }}</h2>

<div>
    @foreach ($messages as $msg)
        <p>
<strong>{{ $msg->from->name }}:</strong>
            {{ $msg->message }}
        </p>
    @endforeach
</div>

<form method="POST" action="{{ route('chat.send') }}">
    @csrf
    <input type="hidden" name="to_user_id" value="{{ $user->id }}">
    <input type="text" name="message" placeholder="Tulis pesan..." required>
    <button type="submit">Kirim</button>
</form>