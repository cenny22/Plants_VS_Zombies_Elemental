#region BOSS FASE 21 — ALARM 3 (DESTRÓI AS GIRAFAS APÓS 8s)

if (is_array(girafas_ativas))
{
    for (var i = 0; i < array_length(girafas_ativas); i++)
    {
        var inst_g = girafas_ativas[i];
        if (instance_exists(inst_g))
        {
            instance_destroy(inst_g);
        }
    }
    girafas_ativas = [];
}

#endregion
