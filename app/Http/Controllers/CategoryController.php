<?php

namespace App\Http\Controllers;

use App\Models\Category;
use Illuminate\Http\Request;

class CategoryController extends Controller
{
    public function index()
    {
        $categories = Category::latest()->paginate(5);
        return view('admin.Category.index', ['categories' => $categories]);
    }
    public function store(Request $request)
    {
        $category = Category::create(['name' => $request->name]);
        return response()->json(['name' => $category]);
    }
    public function edit(Category $category)
    {
        return response()->json(['category' => $category]);
    }
    public function update(Request $request)
    {
        $category = Category::find($request->id);
        $category->name = $request->name;
        $category->save();
        return response()->json("Working");
    }
    public function delete(Request $request)
    {
        $category = Category::find($request->id);
        $category->delete();
        return back();
    }
}
