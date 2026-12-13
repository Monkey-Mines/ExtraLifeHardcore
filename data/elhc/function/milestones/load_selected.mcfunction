# Get the total number of items in elhc:milestones list (e.g., 13)
execute store result score #m_len elhc_const run data get storage elhc:milestones list

# Copy trigger directly as the 0-based list index
scoreboard players operation #m_idx elhc_const = @s elhc_milestones

# Reset all 3 slots first
scoreboard players reset .Milestone1 elhc_total
scoreboard players reset .Milestone2 elhc_total
scoreboard players reset .Milestone3 elhc_total

# Populate Slot 1 (if #m_idx < #m_len)
execute if score #m_idx elhc_const < #m_len elhc_const store result storage elhc:milestones args.idx int 1 run scoreboard players get #m_idx elhc_const
execute if score #m_idx elhc_const < #m_len elhc_const run data modify storage elhc:milestones args.slot set value ".Milestone1"
execute if score #m_idx elhc_const < #m_len elhc_const run scoreboard players set .Milestone1 elhc_total 3
execute if score #m_idx elhc_const < #m_len elhc_const run function elhc:milestones/fetch_entry with storage elhc:milestones args

# Populate Slot 2 (if #m_idx + 1 < #m_len)
scoreboard players add #m_idx elhc_const 1
execute if score #m_idx elhc_const < #m_len elhc_const store result storage elhc:milestones args.idx int 1 run scoreboard players get #m_idx elhc_const
execute if score #m_idx elhc_const < #m_len elhc_const run data modify storage elhc:milestones args.slot set value ".Milestone2"
execute if score #m_idx elhc_const < #m_len elhc_const run scoreboard players set .Milestone2 elhc_total 2
execute if score #m_idx elhc_const < #m_len elhc_const run function elhc:milestones/fetch_entry with storage elhc:milestones args

# Populate Slot 3 (if #m_idx + 2 < #m_len)
scoreboard players add #m_idx elhc_const 1
execute if score #m_idx elhc_const < #m_len elhc_const store result storage elhc:milestones args.idx int 1 run scoreboard players get #m_idx elhc_const
execute if score #m_idx elhc_const < #m_len elhc_const run data modify storage elhc:milestones args.slot set value ".Milestone3"
execute if score #m_idx elhc_const < #m_len elhc_const run scoreboard players set .Milestone3 elhc_total 1
execute if score #m_idx elhc_const < #m_len elhc_const run function elhc:milestones/fetch_entry with storage elhc:milestones args