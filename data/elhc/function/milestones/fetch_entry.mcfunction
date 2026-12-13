# Copy entry from list[$(idx)] into active storage and apply display name
$data modify storage elhc:milestones current set from storage elhc:milestones list[$(idx)]
$data modify storage elhc:milestones current.slot set value "$(slot)"
function elhc:milestones/apply_slot with storage elhc:milestones current