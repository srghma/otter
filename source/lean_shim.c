#include <lean/lean.h>
#include <stdlib.h>

extern int otter_main(int argc, char **argv);

lean_obj_res lean_otter_main(uint32_t argc, lean_obj_arg argv_list, lean_obj_arg w) {
    char **argv = (char **) malloc(argc * sizeof(char *));
    lean_obj_arg curr = argv_list;
    for (uint32_t i = 0; i < argc; i++) {
        if (lean_is_ctor(curr)) {
            lean_obj_arg head = lean_ctor_get(curr, 0);
            argv[i] = (char *) lean_string_cstr(head);
            curr = lean_ctor_get(curr, 1);
        } else {
            argv[i] = "";
        }
    }

    int rc = otter_main((int)argc, argv);
    free(argv);
    return lean_io_result_mk_ok(lean_box_uint32((uint32_t)rc));
}
