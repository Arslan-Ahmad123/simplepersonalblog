@extends('layouts.app')
@section('title','Simple Personal Blog')
@section('content')
    <div class="container mt-5">
        <div class="row ">
            @if (count($articles)>0)
            @foreach ($articles as $article)    
                    <div class=" col-lg-4 col-md-6 col-12 p-0 mb-5">
                        <div class="card mx-auto" style="width: 18rem;">
                            <img src="{{asset('articleImages/'.$article->image)}}" class="card-img-top" alt="...">
                            <div class="card-body">
                            <h5 class="card-title">{{$article->title}}</h5>
                            <p class="card-text"><span style="display:block;height:20px;overflow:hidden;text-overflow: ellipsis;text-wrap:no-wrap">{{$article->description}}</span> ... <a href="{{route('articles.detail',['article'=>$article->id])}}" style="font-size:10px;">Read More</a></p>
                            {{-- <a href="#" class="btn btn-primary">Go somewhere</a> --}}
                            </div>
                        </div>
                    </div>
                    @endforeach
                @endif
        </div>
    </div>
@endsection