<style>
    ul {
        list-style-type:none;
        margin:0;
        padding:0;
    }
    li a:hover {
        background-color:white;
        color:black !important;
    }

</style>



<ul class="h-100" style="position:relative">
    <li class="p-3 bg-light text-dark fw-bold">Simple Personal Blog</li>
    <li>
        <a href="{{route('articles.index')}}" class="text-white text-decoration-none w-100 d-block p-2 text-center">Articles</a>
    </li>
    <li>
        <a href="{{route('categories.index')}}" class="text-white text-decoration-none w-100 d-block p-2 text-center">Categories</a>
    </li>
    <li>
        <a href="{{route('tags.index')}}" class="text-white text-decoration-none w-100 d-block p-2 text-center">Tags</a>
    </li>
    <li style="position:absolute;bottom:0;width:100%">
        <form action="/logout" method="post">
            @csrf
            <button class="p-2 fw-bold" style="all:unset;display:block;background-color:white;color:black;width:100%;cursor:pointer;text-align:center;">Logout</button>
        </form>
    </li>
</ul>