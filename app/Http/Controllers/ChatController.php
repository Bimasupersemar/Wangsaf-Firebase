<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Message;
use App\Models\User;
use Illuminate\Support\Facades\Auth;

class ChatController extends Controller
{
    public function dashboard(Request $request)
    {
        $authUser = Auth::user();
        $selectedUser = null;
        $messages = collect();

        // ambil user yang dipilih kalau ada
        if ($request->has('user')) {
            $selectedUser = User::find($request->user);

            if ($selectedUser) {
                $messages = Message::where(function ($q) use ($authUser, $selectedUser) {
                    $q->where('from_user_id', $authUser->id)
                      ->where('to_user_id', $selectedUser->id);
                })->orWhere(function ($q) use ($authUser, $selectedUser) {
                    $q->where('from_user_id', $selectedUser->id)
                      ->where('to_user_id', $authUser->id);
                })->orderBy('created_at')->get();
            }
        }

        // ambil semua user lain
        $users = User::where('id', '!=', $authUser->id)->get();

        return view('dashboard', compact('users', 'selectedUser', 'messages'));
    }

    public function send(Request $request)
    {
        $request->validate([
            'to_user_id' => 'required|exists:users,id',
            'message' => 'required|string',
        ]);

        Message::create([
            'from_user_id' => Auth::id(),
            'to_user_id' => $request->to_user_id,
            'message' => $request->message
        ]);

        return redirect()->route('dashboard', ['user' => $request->to_user_id]);
    }
}
