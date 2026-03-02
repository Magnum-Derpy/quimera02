function scr_broadcast(_id,message_type,callback)
{
	if event_data[? "event_type"] == "sprite event" && layer_instance_get_instance(event_data[?"element_id"]) == _id
	{
		if event_data[? "message"] == message_type 
		{
			callback();
		}
	}
}