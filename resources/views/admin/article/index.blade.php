@extends('admin.layout.app')
@section('title','Articles')
@section('content')

<style>

    .pagination .active span{
        background-color: black !important;
        color:white !important;
        border-color:black;
    }
    .pagination .page-item .page-link {
        color:black;
        outline: none;
    }
</style>

<div class="controlller">
    <h2 class="py-2 text-center fw-bold">Articles</h2>
    <button type="button" class="btn btn-dark mb-3" data-bs-toggle="modal" data-bs-target="#createmodal">Add New Article</button>
    
    @if (count($articles)>0)
    <table class="table table-striped table-secondary">
        <thead class="thead-dark">
            <tr>
                <th scope="col">Image</th>
                <th scope="col">Title</th>
                <th scope="col">Description</th>
                <th scope="col">Category</th>
                <th scope="col">Tags</th>
                <th scope="col">Actions</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($articles as $article)
                <tr>
                    <th scope="row">
                      <img src="{{$article->image?asset('articleImages/'.$article->image):''}}" width="50px" alt="">
                    </th>
                    <td>{{$article->title}}</td>
                    <td>{{$article->description}}</td>
                    <td>{{$article->category->name}}</td>
                    <td>
                        @if(count($article->tags)>0)
                        @foreach($article->tags as $tag)
                            {{$tag->name}}<br>
                        @endforeach
                        @endif
                    </td>
                    <td>
                        <button class="btn btn-warning edit-tag" data-id='{{$article->id}}'>Edit</button>
                        <form class="d-inline" action="{{route('articles.delete',['id'=>$article->id])}}" method="POST">
                            @csrf
                            @method('delete')
                            <button type="submit" class="btn btn-danger">Delete</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
    <div>
        {{$articles->links('pagination::bootstrap-5')}}
    </div>
@else
    <h4>No Article Found</h4>    
@endif
</div>



{{-- create new tag modal --}}

<!-- Button trigger modal -->
  
  <!-- Modal -->
  <div class="modal fade" id="createmodal" tabindex="-1" aria-labelledby="createModalLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="createModalLabel">Create New Article</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form id="createform" name="createform" enctype="multipart/form-data">
            <div class="modal-body">
                <div class="mb-3">
                    <label for="name" class="form-label">Title</label>
                    <input type="text" name="title" class="form-control" id="title" placeholder="Enter Article Title" required>
                </div>
                <div class="mb-3">
                    <label for="name" class="form-label">Description</label>
                    <textarea name="description" class="form-control" id="description" cols="30" rows="10"></textarea>
                </div>
                <div class="mb-3">
                    <label for="category" class="form-label">Category</label>
                    <select name="category" id="category" class="form-control">
                      <option value="" selected>Select Category</option>
                      @php
                      $categories=\App\Models\Category::get();   
                      @endphp
                      @if(count($categories)>0)
                      @foreach($categories as $category)
                        <option value="{{$category->id}}">{{$category->name}}</option>
                      @endforeach
                      @endif
                    </select>
                </div>
                <div class="mb-3">
                    <label for="tags" class="form-label">Tags</label>
                    <select name="tags[]" id="tags" class="form-control" multiple>
                      <option value="">Select Tags</option>
                      @php
                      $tags=\App\Models\Tag::get();   
                      @endphp
                      @if(count($tags)>0)
                      @foreach($tags as $tag)
                        <option value="{{$tag->id}}">{{$tag->name}}</option>
                      @endforeach
                      @endif
                    </select>
                </div>
                <div class="mb-3">
                    <label for="image" class="form-label">Upload Image</label>
                    <input type="file" name="image" id="image" class="form-control">
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" value="submitcreateform" class="btn btn-primary">Save changes</button>
            </div>
        </form>
      </div>
    </div>
  </div>
{{-- end new tag modal --}}
{{-- update tag modal --}}

<!-- Button trigger modal -->
  
  <!-- Modal -->
  <div class="modal fade" id="updatemodal" tabindex="-1" aria-labelledby="updateModalLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="updateModalLabel">Update Article</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form id="updateform" name="updateform" enctype="multipart/form-data">
            @csrf
            <div class="modal-body">
                <div class="mb-3">
                    <label for="update-title" class="form-label">Title</label>
                    <input type="text" name="update-title" class="form-control" id="update-title" placeholder="Enter Article Title" required>
                    <input type="hidden" name="update-id" id="update-id">
                </div>
                <div class="mb-3">
                    <label for="update-description" class="form-label">Description</label>
                    <textarea name="update-description" class="form-control" id="update-description" cols="30" rows="10"></textarea>
                </div>
                <div class="mb-3">
                    <label for="update-category" class="form-label">Category</label>
                    <select name="update-category" id="update-category" class="form-control">
                      <option value="" selected>Select Category</option>
                      @php
                      $categories=\App\Models\Category::get();   
                      @endphp
                      @if(count($categories)>0)
                      @foreach($categories as $category)
                        <option value="{{$category->id}}">{{$category->name}}</option>
                      @endforeach
                      @endif
                    </select>
                </div>
                <div class="mb-3">
                    <label for="update-tags" class="form-label">Tags</label>
                    <select name="update-tags[]" id="update-tags" class="form-control" multiple>
                      <option value="">Select Tags</option>
                      @php
                      $tags=\App\Models\Tag::get();   
                      @endphp
                      @if(count($tags)>0)
                      @foreach($tags as $tag)
                        <option value="{{$tag->id}}">{{$tag->name}}</option>
                      @endforeach
                      @endif
                    </select>
                </div>
                <div class="mb-3">
                    <label for="update-image" class="form-label">Upload Image</label>
                    <input type="file" name="update-image" id="update-image" class="form-control">
                    <img src="" id="show-image" width="200px" alt="Article Image">
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" value="submitcreateform" class="btn btn-primary">Save changes</button>
            </div>
        </form>
      </div>
    </div>
  </div>
{{-- end update tag modal --}}


@push('custom-script')
<script type="module">
        var createmodal = new Modal(document.getElementById('createmodal'));
        var updatemodal = new Modal(document.getElementById('updatemodal'));
        $("#createform").submit(function(event){
            event.preventDefault();
            var formData=new FormData($(this)[0]);
            $.ajax({
                url:'{{route('articles.store')}}',
                type:'POST',
                data:formData,
                contentType:false,
                processData:false,
                dataType:'json',
                success:function(data) {
                    console.log(data);
                    createmodal.hide();
                    location.reload();
                }
            });
        });

        $(".edit-tag").click(function() {
            const id=$(this).data('id');
            let url='{{route('articles.edit',['article'=>":id"])}}';
            url=url.replace(":id",id);
            $.ajax({
                url:url,
                type:'GET',
                success:function(data) {
                    let article=data.article;
                    $('#update-title').val(article.title);
                    $('#update-description').val(article.description);
                    $('#update-id').val(article.id);
                    if(article.image!=null) {
                        $("#show-image").attr('src','{{asset('articleImages')}}/'+article.image);
                    }
                    var cat_ops=$("#update-category option");
                    for(var i=0;i<cat_ops.length;i++) {
                        if(cat_ops[i].value==article.category_id){
                            cat_ops[i].selected='true';
                        }
                    }
                    var tag_ops=$("#update-tags option");
                    var tags=article.tags;
                    for(var j=0;j<tags.length;j++) {
                        // console.log(tags[j]);
                        for(var i=0;i<tag_ops.length;i++) {
                            if(tag_ops[i].value==tags[j].id){
                                // console.log(tags[j]);
                                tag_ops[i].selected='true';
                            }
                        }
                    }
                }
            });
            updatemodal.show();
        });
        $("#updateform").submit(function(event){
            event.preventDefault();
            let url='{{route('articles.update',['article'=>":id"])}}';
            const id=$('#update-id').val();
            url=url.replace(":id",id);
            var formData=new FormData($(this)[0]);
            $.ajax({
                url:url,
                type:'POST',
                data:formData,
                contentType:false,
                processData:false,
                dataType:'json',
                success:function(data) {
                    console.log(data);
                    updatemodal.hide();
                    location.reload();
                }
            });
        });

    </script>
@endpush
@endsection
