select * from dbo.parks2


create index ix_parks2_park_name 
	on dbo.parks2 (park_name)
where park_name <> 'Green Meadows'