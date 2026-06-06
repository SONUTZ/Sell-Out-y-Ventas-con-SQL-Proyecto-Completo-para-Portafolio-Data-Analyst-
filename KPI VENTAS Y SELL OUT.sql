use dashboard_ventas;
select
	date_format(fecha,'%Y-%m') as mes,
    count(*) as transacciones,
    round(sum(total_venta),2) as ventas_mes,
    round(sum(total_venta)/count(distinct vendedor_id),2) as venta_vendedor,
    round(avg(total_venta),2) as ticket_promedio,
    round((sum(total_venta)-lag(sum(total_venta))
			over(order by date_format(fecha,'%Y-%m')))
		/lag(sum(total_venta))over(order by date_format(fecha,'%Y-%m'))*100,1) as crecimiento_pct
	from ventas
    group by mes
    order by mes;
    
    select 
		v.nombre,
        v.zona,
        v.meta_mensual,
        round(sum(vt.total_venta)/count(distinct date_format(fecha,'%Y-%m')),2) as venta_mensual_promedio,
        round(sum(vt.total_venta)/count(distinct date_format(fecha,'%Y-%m')) / v.meta_mensual * 100,1) as cumplimiento_pct,
        case 
			when sum(vt.total_venta)/count(distinct date_format(fecha,'%Y-%m')) / v.meta_mensual >= 1 then 'cumplio'
			when sum(vt.total_venta)/count(distinct date_format(fecha,'%Y-%m')) / v.meta_mensual >= 0.8 then 'cerca'
            else 'no cumplio'
            end as estado_meta
	from vendedores v
    join ventas vt on v.vendedor_id = vt.vendedor_id
    group by v.vendedor_id, v.nombre, v.zona, v.meta_mensual
    order by cumplimiento_pct desc;
    
    SELECT 
		zona,
        canal,
        count(*) as transacciones,
        round(sum(total_venta),2) as ventas_total,
        round(avg(total_venta),2) as ticket_promedio,
        round(sum(total_venta)*100.0 / (select sum(total_venta) from ventas),1) as partipacion_pct
	from ventas
    group by zona, canal
    order by ventas_total desc;
    
    