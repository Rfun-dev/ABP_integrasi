<?php

namespace App\Http\Controllers;

use App\Models\Mahasiswa;
use Illuminate\Http\Request;

class MahasiswaController extends Controller
{
    public function index()
    {
        $data = Mahasiswa::orderBy('created_at', 'desc')->get();
        return response()->json(['data' => $data]);
    }

    public function search(Request $request)
    {
        $nama = $request->query('nama', '');
        $data = Mahasiswa::where('nama', 'like', "%{$nama}%")
            ->orderBy('created_at', 'desc')
            ->get();
        return response()->json(['data' => $data]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'nim'      => 'required|unique:mahasiswa,nim|max:20',
            'nama'     => 'required|string|max:100',
            'jurusan'  => 'required|string|max:100',
            'angkatan' => 'required|integer',
        ]);

        $mahasiswa = Mahasiswa::create($validated);
        return response()->json(['data' => $mahasiswa], 201);
    }

    public function update(Request $request, $id)
    {
        $mahasiswa = Mahasiswa::findOrFail($id);

        $validated = $request->validate([
            'nim'      => "required|unique:mahasiswa,nim,{$id}|max:20",
            'nama'     => 'required|string|max:100',
            'jurusan'  => 'required|string|max:100',
            'angkatan' => 'required|integer',
        ]);

        $mahasiswa->update($validated);
        return response()->json(['data' => $mahasiswa]);
    }

    public function destroy($id)
    {
        $mahasiswa = Mahasiswa::findOrFail($id);
        $mahasiswa->delete();
        return response()->json(['message' => 'Data berhasil dihapus']);
    }
}
