<?php

namespace App\Http\Controllers;

use App\Models\Artikel;
use Illuminate\Http\Request;

class ArtikelController extends Controller
{

    public function index()
    {
        return Artikel::all();
    }

    public function store(Request $request)
    {
        $request->validate([
            'id_artikel' => 'required|unique:artikels',
            'judul' => 'required|string',
            'tanggal_upload' => 'required|date',
            'penulis' => 'required|string',
            'jumlah_views' => 'required|integer',
            'pupuk' => 'required|string',
            'jumlah' => 'required|numeric',
            'tanggal' => 'required|string',
        ]);

        return Artikel::create($request->all());
    }

    public function show($id)
    {
        return Artikel::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $artikels = Artikel::findOrFail($id);
        $request->validate([
            'id_artikel' => 'sometimes|integer|unique:artikels,id_artikel,' . $artikels->id,
        ]);

        $artikels->update($request->all());
        return $artikels;

    }

    public function destroy($id)
    {
        $artikels = Artikel::findOrFail($id);
        $artikels->delete();
        return response()->noContent();
    }
}
