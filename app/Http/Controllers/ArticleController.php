<?php

namespace App\Http\Controllers;

use App\Models\Tag;
use App\Models\Article;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

class ArticleController extends Controller
{
    public function index()
    {
        $articles = Article::latest()->with('category')->with('tags')->paginate(5);
        return view('admin.article.index', ['articles' => $articles]);
    }
    public function store(Request $request)
    {
        if ($request->file('image') != '') {

            $hashName = $request->image->hashName();
            $request->image->move(public_path('articleImages'), $hashName);
            $article = Article::create([
                'title' => $request->title,
                'description' => $request->description,
                'category_id' => $request->category,
                'image' => $hashName,
            ]);
        } else {
            $article = Article::create([
                'title' => $request->title,
                'description' => $request->description,
                'category_id' => $request->category,
            ]);
        }
        $tags = $request->tags;
        foreach ($tags as $tag) {
            $article->tags()->attach($tag);
        }
        return response()->json(['article' => $article]);
    }
    public function edit(Article $article)
    {
        return response()->json(['article' => $article->loadMissing('tags')]);
    }
    public function update(Request $request)
    {
        $article = Article::find($request->input('update-id'));
        $article->title = $request->input('update-title');
        $article->description = $request->input('update-description');
        $article->category_id = $request->input('update-category');
        $article->tags()->detach();
        $tags = $request->input('update-tags');
        foreach ($tags as $tag) {
            $article->tags()->attach($tag);
        }
        // return response()->json($request->all());
        if ($request->file('update-image') != '') {
            $update_image = $request->file('update-image');
            $hashName = $request->file('update-image')->hashName();
            File::delete(public_path('articleImages/' . $article->image));
            $update_image->move(public_path('articleImages'), $hashName);
            $article->image = $hashName;
        }
        $article->save();
        return response()->json("Working");
    }
    public function delete(Request $request)
    {
        $article = Article::find($request->id);
        $article->tags()->detach();
        $article->delete();
        return back();
    }
    public function home()
    {
        $articles = Article::get();
        return view('welcome', ['articles' => $articles]);
    }
    public function detail(Article $article)
    {
        return view("articleDetail", ['article' => $article]);
    }
}
