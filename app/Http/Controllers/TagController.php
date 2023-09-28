<?php

namespace App\Http\Controllers;

use App\Models\Tag;
use Illuminate\Http\Request;

class TagController extends Controller
{
    public function index()
    {
        $tags = Tag::latest()->paginate(5);
        return view('admin.tag.index', ['tags' => $tags]);
    }
    public function store(Request $request)
    {
        $tag = Tag::create(['name' => $request->name]);
        return response()->json(['name' => $tag]);
    }
    public function edit(Tag $tag)
    {
        return response()->json(['tag' => $tag]);
    }
    public function update(Request $request)
    {
        $tag = Tag::find($request->id);
        $tag->name = $request->name;
        $tag->save();
        return response()->json("Working");
    }
    public function delete(Request $request)
    {
        $tag = Tag::find($request->id);
        $tag->delete();
        return back();
    }
}
