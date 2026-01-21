<?php

namespace App\Http\Controllers;


use App\Models\Wisata;
use Illuminate\Http\Request;

class WisataController extends Controller
{

    public function index()
    {
        return Wisata::all();
    }

    public function store(Request $request)
    {
        $request->validate([
            'id_wisata' => 'required|unique:wisatas',
            'nama_destinasi' => 'required|string',
            'deskripsi_wisata' => 'required|string',
            'foto' => 'nullable|string',
            'video' => 'nullable|string',
        ]);

        return Wisata::create($request->all());
    }

    public function show($id)
    {
        return Wisata::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $wisatas = Wisata::findOrFail($id);
        $request->validate([
            'id_wisata' => 'sometimes|integer|unique:wisatas,id_wisata,' . $wisatas->id,
        ]);
        $wisatas->update($request->all());
        return $wisatas;
    }

    public function destroy($id)
    {
        $wisatas = Wisata::findOrFail($id);
        $wisatas->delete();
        return response()->json(['message' => 'Wisata deleted successfully']);
    }
}
