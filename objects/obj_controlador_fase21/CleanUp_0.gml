#region CLEAN UP

if (ds_exists(global.plantas_escolhidas, ds_type_list)) {
    ds_list_destroy(global.plantas_escolhidas);
}

if (variable_global_exists("bloqueio_plantio_fase21") && global.bloqueio_plantio_fase21)
{
    exit;
}


#endregion
