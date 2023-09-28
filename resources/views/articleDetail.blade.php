@extends('layouts.app')
@section('title',$article->title)
@section('content')
    <div style="width:100vw;height:50vh;" class="border">
        <img src="{{asset("articleImages/".$article->image)}}" style="width:100%;height:100%;"  alt="">
    </div>
    <div class="container mt-5">
        <h2>{{$article->title}}</h2>
        <h5 style="font-size:12px;">Category : <span class="fw-bold">{{$article->category->name}}</span></h5>
        <h5 style="font-size:12px;">Tags : <span class="fw-bold">
            @foreach($article->tags as $tag)
                <span class="badge bg-secondary">
                    {{$tag->name}}&nbsp;
                </span>
            @endforeach
        </span></h5>

        <p>{{$article->description}}</p>
    </div>
@endsection