@extends('admin.layout.app')
@section('title','Tags')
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
    <h2 class="py-2 text-center fw-bold">Tags</h2>
    <button type="button" class="btn btn-dark mb-3" data-bs-toggle="modal" data-bs-target="#createmodal">Add New Tag</button>
    
    @if (count($tags)>0)
    <table class="table table-striped table-secondary">
        <thead class="thead-dark">
            <tr>
                <th scope="col">Id</th>
                <th scope="col">Name</th>
                <th scope="col">Actions</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($tags as $tag)
                <tr>
                    <th scope="row">{{$tag->id}}</th>
                    <td>{{$tag->name}}</td>
                    <td>
                        <button class="btn btn-warning edit-tag" data-id='{{$tag->id}}'>Edit</button>
                        <form class="d-inline" action="{{route('tags.delete',['id'=>$tag->id])}}" method="POST">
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
        {{$tags->links('pagination::bootstrap-5')}}
    </div>
@else
    <h4>No Tag Found</h4>    
@endif
</div>



{{-- create new tag modal --}}

<!-- Button trigger modal -->
  
  <!-- Modal -->
  <div class="modal fade" id="createmodal" tabindex="-1" aria-labelledby="createModalLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="createModalLabel">Create New Tag</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form id="createform">
            <div class="modal-body">
                <div class="mb-3">
                    <label for="name" class="form-label">Name</label>
                    <input type="text" name="name" class="form-control" id="name" placeholder="Enter Tag Name" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Save changes</button>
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
          <h5 class="modal-title" id="updateModalLabel">Create New Tag</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form id="updateform">
            <div class="modal-body">
                <div class="mb-3">
                    <label for="name" class="form-label">Name</label>
                    <input type="text" name="update-name" class="form-control" id="update-name" placeholder="Enter Tag Name" required>
                    <input type="hidden" name="update-id" class="form-control" id="update-id" placeholder="Enter Tag Name" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">Update changes</button>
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
            const name=$("input[name='name']").val();
            $.ajax({
                url:'{{route('tags.store')}}',
                type:'POST',
                data:{name:name},
                success:function(data) {
                    console.log(data);
                    createmodal.hide();
                    location.reload();
                }
            });
        });

        $(".edit-tag").click(function() {
            const id=$(this).data('id');
            let url='{{route('tags.edit',['tag'=>":id"])}}';
            url=url.replace(":id",id);
            $.ajax({
                url:url,
                type:'GET',
                success:function(data) {
                    let tag=data.tag;
                    $('#update-name').val(tag.name);
                    $('#update-id').val(tag.id);
                }
            });
            updatemodal.show();
        });
        $("#updateform").submit(function(event){
            event.preventDefault();
            const name=$("input[name='update-name']").val();
            const id=$("input[name='update-id']").val();
            let url='{{route('tags.update',['tag'=>":id"])}}';
            url=url.replace(":id",id);
            $.ajax({
                url:url,
                type:'PUT',
                data:{name:name,id:id},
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