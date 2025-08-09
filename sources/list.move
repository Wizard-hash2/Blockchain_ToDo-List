/*
/// Module: list
module list::list;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

// a to do list where only owner can mark a task as complete

// object definition
// id
// task - boolean
// description
// add.. 0xc7ca69dc177e4b632598d26d992cd102706ff2b72554c7d1123ab0d0999128c7
//package addr.  0x8ce6e44a32fff68cbcf0c8a2d478d32b83696c0c419b7787dcbd5aca0469bb05 
module list::list {
    use sui::object;
    use sui::transfer;
    use sui::tx_context;

    // To-do item struct
    public struct TodoItem has key, store {
        id: object::UID,
        description: vector<u8>,
        complete: bool,
    }

    // Create a new to-do item and transfer to sender
    public fun create_todo_item(description: vector<u8>, ctx: &mut tx_context::TxContext) {
        let todo = TodoItem {
            id: object::new(ctx),
            description,
            complete: false,
        };
        transfer::transfer(todo, tx_context::sender(ctx));
    }

    // Mark a to-do item as complete
    public fun mark_complete(todo: &mut TodoItem, _ctx: &mut tx_context::TxContext) {
        todo.complete = true;
    }
}