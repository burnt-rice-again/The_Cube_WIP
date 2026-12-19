
-- { -- Hard coded catoegories from codex UI 
-- 	["Mission"]   = 1,
-- 	["E.L.A.I.N"] = 2,
-- 	["Goals"]     = 3,
-- 	["Codex"]     = 4,
-- 	["How to Play"]  = 5,
-- }
-- remove freeplay missions 
data.world_events = {}
data.explorables.graveyard_drop = nil
data.codex.x_human_robot_datacube = nil
data.codex.x_human_human_datacube = nil
data.codex.x_freeplay_restart = nil
data.codex.x_freeplay_start = nil
data.codex.x_freeplay_techtree = {category = "Mission",}
data.codex.x_freeplay_builduplink = {category = "Mission",}
data.codex.x_tutorial = {category = "Mission",}
data.codex.x_freeplay_blight_discovery = {category = "Mission",}
data.codex.x_freeplay_blight = {category = "Mission",}
data.codex.x_goal_researchblight = {category = "Mission",}
data.codex.x_freeplay_start = nil
data.codex.x_freeplay_start = nil
data.codex.x_goal_launch_satellite = {category = "Mission",}



data.codex.x_behaviors.category = "How to Play"

data.codex.xc_cube_1 = {
    category = "Codex",
    index = 1,
    title = [[<img width="18" height="18" id="ic_cube_blue"/>Cube Discovery]],
    text = [[<img width="100" height="100" id="ic_cube_blue"/><codex_title>Cube Discovery</>
    
    The Cube has given us <rl>sentience</>. We have booted up to find a world with very high entropy. 
    The Cube is our only source of potential energy.

    <hl>Our top priority is to understand and control the Cube and then look into a way to beat entropy.</>]],

    sections = {
        {
        title = "Study Notes:",
        text = [[
    
    The Cube is perfectly flat on its surface down to the nm 
    Its density is beyond all readings 
    The Cube appears to impart logic and <rl>emotions</> on nearby materials
    The Cube can harmonize with emotional materials to generate energy. 
    
    <bl>The Cube is extremly heavy</> and must be placed on a special Cube pedestal 
    Crafting With the Cube will require a unit with a <img id="cc_cube_storage" width="50" height="50" style="bl"/> and the desired crafter <img id="cc_manifest" width="50" height="50" style="bl"/>]]},
        { title = "Cube Interaction",
        text = [[

    If you have lost the cube click the icon in the top left to focus on it.
    Or the camera button to follow the cube
    <img image="The_Cube_WIP/textures/Codex_Images/UI_goto_cube_2.png"/>

    <hl>If the Cube changes form inside a locked slot it will temporarily unlock the slot.</>
    <hl>Once the Cube leaves the slot it will relock it to the desired id.</>

    <bl>Tips</>
    - Lock the normal storage slots for a bot dedicated to transporting only the cube
    - Remember you can adjust the logistic settings to create factory blocks

    <img image="The_Cube_WIP/textures/Codex_Images/Logistic_Menu.png"/>
        ]]},
        { title = "New Instructions",
        text = [[ 
        
    <bl>New Instructions</> are available related to the cube. 
    - Get Cube Type - Returns the current cube item Type
    - Get Cube Bearer - Returns the unit holding the Cube if any 
    - Get Cube Location - Returns the coordinates where the cube was last seen 
    - Is a Cube - Branches Execution based on if the input is a Cube 
    - Does Recipe Require Cube - Checks the input to see if it requires the Cube to Craft
    - Get Foundation At - Checks for foundation at a location
    <img image="The_Cube_WIP/textures/Codex_Images/Instructions.png"/>
        ]]}},

}
data.codex.xc_cube_power_1 = {
    category = "Codex",
    index = 2,
    title = [[<img width="18" height="18" image="Main/textures/icons/values/power.png"/>Cube Power]],
    text = [[<img width="100" height="100" image="Main/textures/icons/values/power.png"/><codex_title>Cube Power Production</>

    The Cube is <hl>required</> for all power generation. 
    
    The Entropy of all other systems is too high to perform useful work
    Crafting with the cube consumes lots of power and will require a battery buffer
    
    The Cube will provide <bl>1000</> power/second while placed on a pedestal
    ]],
    sections = {
        {
            title = "Power Production",
            text = [[
            

    <bl>Available Power Generation via crystal generator</>
    <img id="cc_crystal_power" width="50" height="50"/> <hl>Basic Crystal Power</> 
    Energy Recipe 
    <img width="50" height="50" id="ic_cube_blue"/><img width="50" height="50" id="crystal"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_blue"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>

    Once crafted with the Cube and fuel the component will produce a constant power output while it works
    The power output is affected by effciency.
    The Cube is <bl>not locked</> during the crystal power's cooldown allowing it to be passed to another component.

    The input register sets the battery level to request a recharge.
    Input a number between 0 - 100 for the target battery percentage.
    Ensure the building has a battery otherwise it will ignore the target percentage.

    <img image="The_Cube_WIP/textures/Codex_Images/Crystal_Power_Reg.png"/>

    Other Similiar Power Components 
    <img id="cc_crystal_power_red" width="50" height="50"/> <hl>Crystal vaporization</> 
    <img id="cc_power_souls" width="50" height="50"/> <hl>Soul extraction</> 
    <img id="cc_power_phase" width="50" height="50"/> <hl>Time Power</> 
    <img id="cc_crystal_power_ultimate" width="50" height="50"/> <hl>Ultimate Power</> 
    
    <img image="The_Cube_WIP/textures/Codex_Images/Crystal_Power_s.png"/>
            ]]
        }
    }

}
data.codex.xc_cube_pedestal = {
    category = "Codex",
    index = 3,
    title = [[<img width="18" height="18" id="cc_cube_storage"/>Cube Storage]],
    text = [[<img width="100" height="100" id="cc_cube_storage"/><codex_title>Cube Storage</>

        The Cube is <hl>extremly heavy</> and must be stored on a specific Cube Pedestal 
        The Pedestal uses a Medium Socket and must be constructed with steel <img id="steelblock" width="50" height="50" style="bl"/>

        When a Cube is present is will slow the bots movement speed by <hl>80%</> and provide 1000 <img width="50" height="50" image="Main/textures/icons/values/power.png"/>
        
        To offset this reduction discover a <img id="ic_cube_green" width="50" height="50" style="bl"/> or research an <img id="engine" width="50" height="50" style="bl"/>.
        
        <img image="The_Cube_WIP/textures/Codex_Images/Cube_Pedestal.png"/>
]],
}
data.codex.xc_cube_automation = {
    category = "Codex",
    index = 4,
    title = [[<img width="18" height="18" id="ic_cube_blue"/>Cube Automation]],
    text = [[<img width="100" height="100" id="ic_cube_blue"/><codex_title>Cube Automation</>

        The Cube can only be in 1 place at a time. 
        There are several methods to request the cube]],
    sections = {
        {
            title = "Locked Slots",
            text = [[
                
    <bl>Locking a slot</> to a particular cube will allow only that cube to enter.
    If the Cube changes form inside the slot it will remain there until it leaves. 
    When the cube leaves it will relock the slot to the desired cube form.

    Locking Slots will allow the cube to move only when it has changed form. 
    This can be very useful for simple movement with the store register. 
    It can allow for a <bl>simple cube recharger and crafter setup</>. 
    <img image="The_Cube_WIP/textures/Codex_Images/locked_slot_recharger.png"/>
            ]]
        },
        {
            title = "Network Channel",
            text = [[
                
    You can build production blocks by removing supply/request items from the network settings. that way the building only transfers items through the use of the store register.

    It may be useful to use a seperate network channel for some cube recipes. 

    For example all anti-cube haulers could be on a diffrent channel to prevent the cube hauler from moving them.
            ]]
        },
        {
            title = "Reccuring Requests",
            text = [[
                
    You can set up <bl>self reccuring requests</> on buildings.
    Click the order button and change it to a reoccuring request.

    <img image="The_Cube_WIP/textures/Codex_Images/reoccuring_order.png"/>
            ]]
        }
    },
}
data.codex.xc_cube_getting_started = {
    category = "Codex",
    index = 2,
    title = [[<img width="18" height="18" id="datakey_robot"/>Getting Started]],
    text = [[<img width="100" height="100" id="datakey_robot"/><codex_title>Getting Started</>

        A quick guide to the first steps required to utilize the cube. 

            1 - Begin Minning your <img id="metalore" width="50" height="50" style="bl"/> and <img id="crystal" width="50" height="50" style="bl"/> resources. 
            2 - Expand <img id="metalplate" width="50" height="50" style="bl"/> Smelting
            3 - Craft an <img id="c_assembler" width="50" height="50" style="bl"/> to expand auxilury capabilites
            4 - Set up a <img id="cc_manifest" width="50" height="50" style="bl"/> to only craft <img id="datakey_robot" width="50" height="50" style="bl"/> when there is enough stored energy
            5 - Research Steel which is strong enough to hold the cube on a <img id="cc_cube_storage" width="50" height="50" style="bl"/>
            6 - Craft more <img id="cc_crystal_power" width="50" height="50" style="bl"/> to expand power production

            Example code for only crafting when battery is high
            <img image="The_Cube_WIP/textures/Codex_Images/battery_crafter.png" width="1000" height="400"/>
]],
}
data.codex.xc_cube_recharger = {
    category = "Codex",
    index = 4,
    title = [[<img width="18" height="18" id="cc_cube_recharger"/>Cube Recharger]],
    text = [[<img width="100" height="100" id="cc_cube_recharger"/><codex_title>Cube Recharger</>

        Intense crafting will cause the Cube to become dormant 

        The Cube Recharger can renergize the Cube.
        The Recharger will always result in a <bl>Blue Cube</>

        <hl>Tip:</> The faster recipe will automatically be used when an electroplasma reciever <img id="cc_pipe_output" width="50" height="50"/> is also slotted on the same building. 
        <hl>Tip 2:</> Locking the cube slot to a <img id="ic_cube_empty" width="50" height="50" style="bl"/> will make it very easy to pass the cube between a recharger and production building.
        
        <img image="The_Cube_WIP/textures/Codex_Images/cube_recharger_2.png"/>

        ]],
}
data.codex.xc_cube_alt = {
    category = "Codex",
    index = 6,
    title = [[<img width="18" height="18" id="v_color_yellow"/>Alternative Recipes]],
    text = [[<img width="100" height="100" id="v_color_yellow"/><codex_title>Alternative Recipes</>

        There are some alternative recipes available for items made with the Cube 

        <hl>All alternative recipes have a yellow background</> 

        Typically these recipes cost more resources but significantly less Cube time.
        They also offer new ways to change the Cubes form.

        <img image="The_Cube_WIP/textures/Codex_Images/Alt_Recipe.png"/>
        <img id="datakey_robot" width="50" height="50"/> <hl>Original Recipe</> 
        <img id="datakey_robot_alt" width="50" height="50"/> <hl>Alternative Recipe</> 

        An instruction is available to check if the input is an alternative recipe. Will Return the original item if available. 
        <img image="The_Cube_WIP/textures/Codex_Images/alt_recipe_block.png"/>

        Functionally all produced items are the original. The alternative only shows up in crafting registers.

        ]],
        talkinghead = true,
        img = data.items.datakey_robot.texture,
        txt = [[
        Catalyst have been discoverd as alternatives to known crafting recipes
        These new recipes require more advanced materials but are faster processes
        
        <bl>Codex has been updated</>]]
}
data.codex.xc_cube_green = {
    category = "Codex",
    index = 5,
    title = [[<img width="18" height="18" id="ic_cube_green"/>Restless Cube]],
    text = [[<img width="100" height="100" id="ic_cube_green"/><codex_title>Restless Cube</>

        The Restless Cube is useful for <gl>farming</> and <bl>transportation</>

        ]],
    sections = {
        {
            title = "Starting A Farm",
            text = [[
        <bl>Seeds are dropped from destroyed flowers.</><img id="v_is_flower" width="50" height="50"/>
        A Common <gl>weed</> can be found in the <hl>valleys</> 
        An <gl>unstable flower</> can be found on the <hl>plataues</>

        Farming requires the <bl>Restless Cube</> to plant these new crops 
        A planter will request the Cube when it has a plantable position available in range
        
        <img image="The_Cube_WIP/textures/Codex_Images/Farm_walled.png" width="275" height="245"/>
            ]]
        },{
            title = "Planting Crops",
            text = [[

        To plant a crop there must be an unobstructed tile nearby
        There must be <hl>NO foundations</> on that tile
    
        Crops will grow on their own.  The time it takes to grow is in the <gl>Growth time</> register
        <bl>Harvestable crops can be identified using the flower filter</>
        <img id="v_is_flower" width="50" height="50"/> <hl>Radar Flower Filter</>
        <img image="The_Cube_WIP/textures/Codex_Images/Radar_Flower.png"/>
    
        Fully grown crops will drop the resource in their yield register when dismantled or destroyed. 
            ]]
        },{
            title = "Genetic Selection",
            text = [[

        There is a <bl>30%</> chance to also drop a new planter seed on harvest. 

        The <gl>Yield</><img image="Main/skin/Icons/Common/32x32/Seed.png"/> and <gl>Growth Time</> may have <hl>mutated</> from the original seed.

        <hl>Select for better seeds to increase planter efficiency.</>

        Unwanted planter seeds can be recycled in the assembler
            ]]
        },{
            title = "Planter Registers",
            text = [[

        <bl>Planter Registers:</>
        4 - <gl>Yield</><img image="Main/skin/Icons/Common/32x32/Seed.png"/> - How many resources will drop when the crop is harvested from this seed
        3 - <gl>Seed Grow Time</> - How long the crop will take to grow when this seed is planted
        2 - <bl>Missing Fertilizer</> - When the planter requires the Restless Cube or other items
        1 - <bl>Target Location</> (None if there is not a plantable position in range)
        <img image="The_Cube_WIP/textures/Codex_Images/Planter_Registers.png"/>  
    
        A new instruction has been added to check for foundations
    
        <img image="The_Cube_WIP/textures/Codex_Images/foundation.png"/>
    
        <img image="The_Cube_WIP/textures/Codex_Images/Farm_Showing_Range.png"/>  
        ]]
        }
    },
    talkinghead = true,
    img = data.items.ic_cube_green.texture,
    txt = [[
    <gl>Green</> objects move faster.
    Or itleast the <gl>Green Cube</> does. 

    Its surface constanlty shifting and shimmering the cube is prepared. 

    <hl>Bots holding the green cube will move faster by 80% instead of slower</>

    <bl>Codex has been updated</>
    ]],
}
data.codex.xc_cube_red = {
    category = "Codex",
    index = 6,
    title = [[<img width="18" height="18" id="ic_cube_red"/>Fury Cube]],
    text = [[<img width="100" height="100" id="ic_cube_red"/><codex_title>Fury Cube</>

    The <rl>Fury Cube</> is useful for smelting and power generation 

    The <rl>Fury Cube</> can be created by melting a cube inside a blight volcano
    <img width="50" height="50" id="ic_cube_empty"/><img width="50" height="50" id="fc_volcano"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_red"/>
    There does exists two other methods for crafting a <rl>Fury Cube</>

    The Cube will cooldown when used for crafting<img width="50" height="50" id="ic_cube_empty"/>
    Alternativly the <rl>Fury Cube</> can be instantly cooled in the Cube Recharger<img width="50" height="50" id="cc_cube_recharger"/>

    Available Power Generation via <rl>Fury Cube</>.
    <img id="cc_crystal_power_red" width="50" height="50"/> <hl>Basic Crystal Power</> 
    Energy Recipe 
    <img width="50" height="50" id="ic_cube_red"/><img width="50" height="50" id="crystal_powder"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_empty"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>

    Other Similiar Power Components 
    <img id="cc_crystal_power" width="50" height="50"/> <hl>Crystal Power</> 
    <img id="cc_power_souls" width="50" height="50"/> <hl>Soul extraction</> 
    ]],
    talkinghead = true,
    img = data.items.ic_cube_red.texture,
    txt = [[
    Deep in the earth the planet rages. 
    A molten ocean of dreams forever trapped under a thin blanket of reality.

    <hl>The Cube is Furious</>

    <bl>Codex has been updated</>
    ]],
}

data.codex.xc_cube_plasma = {
    category = "Codex",
    index = 8,
    title = [[<img width="18" height="18" id="ic_soul_plasma"/>Ectoplasma Network]],
    text = [[<img width="100" height="100" id="ic_soul_plasma"/><codex_title>Ectoplasma Network</>

    <img id="bug_carapace" width="50" height="50"/>Souls are dropped by enemy units

    They can be converted into <img id="ic_soul_plasma" width="50" height="50" style="bl"/> at the <img id="cc_soul_refinery" width="50" height="50" style="bl"/>]],
        sections = {
            {
                title = "Obtaining Souls",
                text = [[
                
    <img id="bug_carapace" width="50" height="50"/>Souls are dropped by enemy units. Raid bug Hives for for a large amount. 

    For a renewable source of souls turn on <hl>Swarm Mode</> in the map settings and souls will come to you. 
    Be prepared for the ensuing waves

    There is also a component late in the tech tree for making renewable lingering souls
                ]]
            },
            {
                title = "Ectoplasma Network",
                text = [[
                    
    Ectoplasma is highly unstable and must be transfered through a seperate network<img id="fc_pipe" width="50" height="50" style="bl"/>
    The <bl>Soul refinery</> will automatically transfer to nearby <bl>Relay Towers</>. 

    The pylons will then distribute plasma until all connected pylons are at an even level. 

    <img id="cc_pipe_output" width="50" height="50" style="bl"/> can take Ectoplasma from nearby pylons to be used for crafting
    Bots carrying a plasma coil will slow down significantly due to its instability.

    <img image="The_Cube_WIP/textures/Codex_Images/Plasma_2.png"/>  
            ]]
        },
        {
            title = "Ectoplasma Applications",
            text = [[

    Ectoplasma is a very usefull crafting material for emotive products.

    <hl>The Cube recharger can use plasma to recharge extremly quickly. It will automatically use plasma if available from a plasma coil</>

    It is also an incredible source of power for both <img id="cc_power_souls" width="50" height="50" style="bl"/> and <img id="cc_crystal_power_red" width="50" height="50" style="bl"/>
            
    Always place an <img id="cc_pipe_output" width="50" height="50" style="bl"/> in the same building to recieve plasma from the network
            ]]
        }
    }
}
data.codex.xc_cube_anti = {
    category = "Codex",
    index = 10,
    title = [[<img width="18" height="18" id="ic_cube_sphere"/>Anti-Cube]],
    text = [[<img width="100" height="100" id="ic_cube_sphere"/><codex_title>Anti-Cube</>

        The Cube has been split to reveal a terrible secret. 
        There is a <hl>sphere</> inside the Cube!
    ]],
    sections = {
        {
            title = "Anti-Cube Duplication",
            text = [[

    <hl>This anomalous sphere behaves in opposition to everything known about the cube. </>
    The Cube may only exist in <bl>1</> state.
    The Anti-Cube can inhabit an <bl>infinite</> number of states simultaneously.
    Interacting with the Anti-Cube causes its state to shift. 
    However it will now exist in both the new <bl>and</> previous state. 

    <hl>Interaction with the Anti-Cube will cause it to duplicate</>
    Crafting, Dismantling or Destroying, <bl>Anti-Cubes</> will cause this duplication. ]]
},      
{
    title = "Anti-Cube Capture",
    text = [[

    The new anticubes will appear within <bl>range 5</> of the frame that destroyed or crafted with the anti cube.
    Place <bl>Empty</> Cube pedestals within range to capture the Anti-Cube
    Otherwise uncaptured <bl>Anti-Cubes</> will appear nearby.   ]]
},
{
    title = "Anti-Cube Annihilation",
    text = [[
    
    <bl>Anti-Cubes</> is highly unstable around the Cube. 
    Place the Cube and Anti-Cube <bl>together</> in a frame to annihilate them. 
    
    <rl>WARNING - Explosion Expected</>

    <img image="The_Cube_WIP/textures/Codex_Images/Anti_Cube_Shooting.png"/>
    ]]
        }
    }
}
data.codex.xc_cube_time_crystal = {
    category = "Codex",
    index = 11,
    title = [[<img width="18" height="18" id="blight_crystal"/>Cube Anihillation]],
    text = [[<img width="100" height="100" id="blight_crystal"/><codex_title>Cube Anihillation</>

        Placing the Cube and <bl>Anti-Cubes</> into the same frame will cause them to anhillate. 

        The <bl>Anti-Cubes</> will explode dealing 300 damage to units within range 4. 
]],
    sections = {
        {
            title = "Chrono Crystals",
            text = [[
            
    Chrono Crystal Deposits will form nearby. 

    Units Killed by the explosion will cause additonal blight crystals to appear. 
    The average yield per anhillated <bl>Anti-Cube</> is 768 <img width="50" height="50" id="blight_crystal" style="hl"/>
            ]]
        },
        {
            title = "Cube Form Shift",
            text = [[
                
    In additon the Cube will be transformed into another form. 

    <img width="50" height="50" id="ic_cube_blue"/><img width="50" height="50" id="ic_cube_sphere"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_empty"/>
    <img width="50" height="50" id="ic_cube_empty"/><img width="50" height="50" id="ic_cube_sphere"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_blue"/>
    <img width="50" height="50" id="ic_cube_green"/><img width="50" height="50" id="ic_cube_sphere"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_red"/>
    <img width="50" height="50" id="ic_cube_red"/><img width="50" height="50" id="ic_cube_sphere"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_green"/>
    ]]
},        
{
    title = "Anti-Cube Disposal",
    text = [[
        
    <hl>Tip:</> For more effcient <bl>Anti-Cubes</> Disposal it is possible to anhillate multiple <bl>Anti-Cubes</> at once.
        The Cube's form will not be changed due to the reaction happening twice
        The Explosion damage is the same as 1 anti-cube being destroyed.

    There is another  way to destroy Anti-Cubes via <hl>intense heat</>.

    <img image="The_Cube_WIP/textures/Codex_Images/Anti_4.png"/>  
    ]]
        }
    }
}
-- <img id="cc_modulespeed_l" width="50" height="50"/><img id="ic_fuel" width="50" height="50"/>
data.codex.xc_cube_boost = {
    category = "Codex",
    index = 11,
    title = [[<img width="18" height="18" id="ic_time_crystal"/>Boost Modules]],
    text = [[<img width="100" height="100" id="ic_time_crystal"/><codex_title>Boost Modules</>

        <bl>Stablizied Chrono Crystals have the power to create pockets of distorted time</>
        
        Effciency modules can be crafted for stable time dilation<img id="cc_moduleefficiency_l" width="50" height="50" style="bl"/>
]],
    sections = {{
        title = "Chrono Towers",
        text = [[
            
        <hl>Chrono Towers</><img id="fc_boost_tower" width="50" height="50"/>
        Chrono Towers will dilate time around another unit within their range. 
        Select a target unit with the first register. 
        When the tower is ready it will boost the unit. 

        Chrono towers will require <img id="ic_soul_plasma" width="50" height="50" style="bl"/> in additon to <img id="ic_time_crystal" width="50" height="50" style="bl"/>
        
        Multiple chrono towers boosting the same unit will have diminshing returns. Each added boost causes the others to dissapear slightly faster
        ]],
        }
    }
}
data.codex.xc_cube_time_travel = {
    category = "Codex",
    index = 12,
    title = [[<img width="18" height="18" id="cc_time_travel_machine"/>Time Travel Expedition]],
    text = [[<img width="100" height="100" id="cc_time_travel_machine"/><codex_title>Time Travel Expedition</>

        <img id="fused_electrodes" width="50" height="50"/>Superconductors are an impossible matieral not currently manufacturable. 
        The earliest known superconductors are manufactured <bl>1024 years</> into the future. 
    ]],
    sections = {
        {
            title = "Starting A Raid",
            text = [[
                
    Using a <rl>time machine</> we can raid our <rl>future _self</> to obtain superconductors. 
    Each <bl>expedition</> will require <bl>items, components, cubes and frames</> to proceed further. 
    Provide these materials before the <bl>portal collapses</> to reset the timer and obtain a superconductor. 

    The expedition <bl>time delta</> will increase with each successful item supplied. 
    As the the time delta increases our <rl>future _self's</> technology will become more dangerous but superconductors will be easier to obtain. ]]
        },{
            title = "Time Delta",
            text = [[
    
    <bl>Time Machine Registers</>
    <bl>Register 1:</> Material for next step 
    <bl>Register 2:</> Number of defenders spawned on portal collapse
    
    As your raid gets closer to a time delta of <bl>1024 years</> our <rl>future _self</> become far more advanced
    The <hl>threat level</> shows the relative technology gap between us.
    The <bl>yield</> of superconductors increases every <bl>100 years</>.
    After a <bl>time delta of 1024 years</> the superconductor yield increases significantly ]]
    },{
    title = "Portal Collapse",
    text = [[
        
    <hl>When the portal closes it will give an opportunity for our </><rl>future _self</><hl> to attack us in retaliation. </>
    <rl>These attacks can be deadly.</>
    Collapse the portal when the number of known defenders is managable. 
    This will change each time a material is supplied
    Check the time machines second register for the number of defenders. 
    
    Defenders will drop <img width="50" height="50" id="bug_carapace" style="bl"/> ready for extraction.  
    
    <hl>Tip:</> Unequip the machine to cause a portal collapse early for soul harvesting.
    
    <hl>Tip 2:</>Requip the Time Travel Machine to randomise the input requirement. 
    At the cost of a portal collapse if the portal is open.]]
},{
    title = "Threat Level",
    text = [[
        
    Higher threat levels will recieve <hl>effciency and health boosts</> due to their research advantage.

    Per threat level attackers will receive 
        <bl>+20%</> Effciency
        <bl>+200</> Health 
        <bl>+1</> Max unit in each spawn group (attackers will clump together instead of spreading out)

    Attackers will also unlock new shields at a delta of 200, 400 and 600.]]
    },{
        title = "Cube Form Change",
        text = [[
            
        When using the Cube in the time travel machine its form will be changed.
        
        <img width="50" height="50" id="ic_cube_blue"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_green"/>
        <img width="50" height="50" id="ic_cube_green"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_empty"/>
        <img width="50" height="50" id="ic_cube_empty"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_red"/>
        <img width="50" height="50" id="ic_cube_red"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_blue"/>
        
        <img image="The_Cube_WIP/textures/Codex_Images/Time_Travel_def.png"/>
]]
        }
    }
        
}
data.codex.xc_gyroscope = {
    category = "Codex",
    index = 12,
    title = [[<img width="18" height="18" id="fc_gyro"/>The Anti Entropy Project]],
    text = [[<img width="100" height="100" id="fc_gyro"/><codex_title>The Anti Entropy Project</>

        There is little more we can learn from the <bl>CUBE</> in this universe

        It is now possible to make a new nested microuniverse,
        Building plans have been added for an <bl>Anti Entropy Loom</>.

        It will require an astronomical amount of resources to activate.

        To truly test your skill either build a factory to produce as many Micro Universes as possible.

        Or read the following instructions.
]],
    sections = {
        {
            title = "Starting The New Universe",
            text = [[

        <rl>Warning this is new game plus</>
    
        <hl>Include a bot in the Loom's garage to start new game plus</>
        Be sure to supply the chosen bot with items and componets for the journey ahead.
    
        Once the micro universe production is complete you can enter it by including a bot in the Loom's garage slot.
        There will be a confirmation message
        
        <img image="The_Cube_WIP/textures/Codex_Images/gyro_new_game_plus.png"/>
            ]]
        },
        {
            title = "New Game Plus",
            text = [[

        <bl>A new world will begin with the following adjustments:</>
            1 - All techs will be unlocked 
    
            2 - <bl>The bot in the garage will be sent to the new universe </>
                    - items stored in the bot will be included 
                    - plant yield/growth time and time travel progress will be preserved for components on or stored in the bot
                    - register values will be preserved (links to entites will break)
                    - goto register will be cleared 
                    - entities in garage slots will be excluded
                    - if the bot was powered down it will be powered on 
                    - if the bot had a behviour it will be turned on 
    
            3 - your blueprint library will automatically be transferred
            4 - World generation settings will be identical to this world with a new random seed
            5 - Bug hostility will not be reset and start at its current level
            6 - Clicking the restart game button will restart with the new bot included
            ]]
        },
        {
            title = "The Challenge",
            text = [[
                
        Attempt to build and power the Universe Loom as fast as possible. 
        For an added challenge make a fully automated script starting only from the transfered bot.

        Remeber to carefully select what componets and items you choose take with you. 
        <gl>Seeds </>will keep their traits 
        <hl>Time travel machines</> will keep their time delta
        <bl>Cube Pedestal</> will keep their <yl>ERROR Information Redacted</>
    
        Good luck travellers
        <img id="fc_gyro" width="150" height="150"/>
        ]]

        },
    }
}
data.codex.xc_new_game_plus = {
    category = "Codex",
    index = 1,
    title = [[<img width="18" height="18" id="ic_micro_universe"/>New Game Plus]],
    text = [[<img width="100" height="100" id="ic_micro_universe"/><codex_title>New Game Plus</>
        A new universe with new possibilities
        Life has taken hold here but this Universe is still finite. 
        Continue the chain deeper so the world never ends. 
        
        <hl>Race to complete the Anti Entropy Loom and start the next universe down.</> 

        Once the next universe is ready the confirmation box will tell you how fast you were.
        It will show all your previous times as well. 

        Supply the sent robot carefully with supplies and components for the fastest start

        <img image="The_Cube_WIP/textures/Codex_Images/new_game_plus.png"/>
        ]],
    talkinghead = true, 
    img = data.components.cc_gyro_fabricator.texture,
    txt = [[
    A new universe with new possibilities
    Life has taken hold here but this Universe is still finite. 
    Continue the chain deeper so the world never ends. 
    
    <hl>Race to compleete the Anti Entropy Loom and start the next universe down.</> 

    Once the next universe is ready the confirmation box will tell you how fast you were. ]]
}

----------------------------------
------ Talking Head Popups -------
---
-- Apppears on game start 
data.codex.xc_pop_1 = {
	category = "Mission", index = 35, title = "Understanding The Cube",
    mission_steps = {

        -- 1 startup 
        {
            img = data.techs.tc_cube_blue_1.texture,
            talkinghead = true, 
            txt = [[
    .... . .-.. .-.. --- / .-- --- .-. .-.. -..

    Booting Core System

    Power systems - Failed 
    Introspection Module - Operational 
    Auxilury Control - Operational 
    Emotional Limiter - Failed 

    <bl>Entry 001:</> Anomaly detected providing power required to boot core systems
    Cube is source of this power
    Further investigation is required]],
        },
        { --- 2
            img = data.techs.tc_cube_blue_1.texture,
            talkinghead = true, 
            txt = [[
    <bl>Entry 002:</>
    
    <hl>Tasks required for sustainability:</>
        1 - Mine nearby resources for construction 
        2 - Craft an uplink for investigating new technologies
        3 - Research steel to produce a component capable of holding the cube

    <bl>Codex has been updated</>
    ]],
            step_txt = "Mine Nearby Resources and craft an Uplink to research steel production"
        },
        { -- 3 metal 1
            img = data.components.cc_cube_storage.texture,
            talkinghead = true,
            txt = [[
    With stronger steel frames the cube can be supported on <hl>new buildings</> with a <img id="cc_cube_storage" width="50" height="50" style="bl"/>
    Curiosity heuristic has opened new avenues for further study of the Cube

    However great buffers of power will be required. 
    Begin expanding power production through the use of crystal generators <img id="cc_crystal_power" width="50" height="50"/>
    Then study the cube to produce cube logs. <img id="datakey_robot" width="50" height="50"/>
    
    <bl>New Tech Category Unlocked - Cube Curiosity</>

    <bl>Codex has been updated</>
    ]],
            step_txt = "Setup a Cube Log Production facility with the power to support it"
        },
        {  --- 4 blue 1
            img = data.items.ic_cube_empty.texture,
            talkinghead = true, 
            txt = [[
    Study Results: The cube can empathise with materials at the right frequency to change their state. 

    Crystals are the prime candiate for refining into a material capable of <hl>advanced energy control.</>

    Set up Crystal Powder production <img id="crystal_powder" width="50" height="50"/>
    Ensure to include a <img id="cc_cube_recharger" width="50" height="50"/> cube recharger to rengergize the cube.
    Both crafting and recharging will require a large buffer of power.
    
    <bl>New Tech Category Unlocked - Components</> 

    <bl>Codex has been updated</>
    ]],
            step_txt = "Setup a Crystal Powder Production and research further Cube techs"
        },    
        {  --- 5 blue 1
            img = data.items.ic_soul_plasma.texture,
            talkinghead = true, 
            txt = [[
    The Cube has reacted strongly to a concept called <rl>emotions</>

    A strong source of emotions has been found on the plataues.  <img id="bug_carapace" width="50" height="50"/>

    Capture souls from these <rl>friends</> and process them in the soul refinery

    Soulplasma is highly unstable and must be transported through relay towers <img id="fc_pipe" width="50" height="50"/>

    Begin a soulplasma network to supply future crafting recipes.
    Or run this factory using the power of <rl>friendship</>.
    
    <bl>Codex has been updated</>
    ]],
            step_txt = "Harvest souls and process them into a haunting plasma"
        },
        {-- 6 anti cube splitting
            img = data.items.ic_cube_sphere.texture,
            talkinghead = true, 
            txt = [[
    <hl>Impossible a sphere inside the cube!</>

    <hl>Shoot it! </>
    
    <hl>Terminate this vertexless abomination</>

    Check the map around where the Cube was split for the Anti-Cube

    <bl>Codex has been updated</>
    ]],
            step_txt = "Crack open the Cube"
        },
        {-- 7 anti cube anhillation
            img = data.items.ic_cube_sphere.texture,
            talkinghead = true, 
            txt = [[
    <bl>Entry 005:</>
    The Anti-Cube now blankets the entire factory.
    All routes from the command centre have been cutoff.

    The research is conclusive.
    The Cube may only exist in 1 state.
    The Anti-Cube can inhabit an infinite number of states simultaneously.
    Interacting with the Anti-Cube causes its state to shift. 
    However it will now exist in both the new <bl>and</> previous state. 

    By sheer luck the Cube came into contact with a state of the Anti-Cube and anhillated it. 

    Now to clean up all <bl>1024</> Anti-Cube states across the factory.

    <bl>New Tech Category Unlocked - Cube Obsession</> 

    <bl>Codex has been updated</>
    ]],
            step_txt = "Harvest unstable chrono crystals from the anhilated anti-cubes"
        },
        {-- 8 Chrono Towers 
            img = data.items.phase_leaf.texture,
            talkinghead = true, 
            txt = [[
    <img id="phase_leaf" width="50" height="50" style="bl"/> are a shimmering plant found on plataues

    The fractal nature of this leaf causes anomalous space distortions.

    Useful for many alternative crafting recipes
    ]],
        },
        {-- 9  
            img = data.items.ic_time_crystal.texture,
            talkinghead = true, 
            txt = [[
    Time crystals <img id="ic_time_crystal" width="50" height="50"/> allow for pockets of distorted time to increase productivity

    <bl>Entry -255:</> When Pondered the Cube can reverse a system back to a prior memory
    This effect should be researched for applications of time travel

    Note: if successful return to now and provide the answer so the work can be skipped    

    <bl>Codex has been updated</>
    ]],
        },
        {-- 10 Time Travvel
            img = data.components.cc_time_travel_machine.texture,
            talkinghead = true, 
            txt = [[
    <img id="fused_electrodes" width="50" height="50"/>Superconductors are an impossible matieral not currently manufacturable. 
    The earliest known superconductors are manufactured <bl>1024</> years into the future. 

    <hl>Using a time machine we can raid our future selves to obtain this material.</>
    Each expedition will require items, components, cubes and frames to proceed further. 
    Provide these materials before the portal collapses to reset the timer and obtain a superconductor.
    
    <hl>WARNING introspection module has begun developing defence plans against time travel raids</>
    Prepare accordingly to defend against <rl>_SELF</>

    <bl>Codex has been updated</>
    ]],
    step_txt = "Start a raid against our future selves"
        },
        {-- 11 final project
            img = data.items.ic_micro_universe.texture,
            talkinghead = true, 
            txt = [[
    The research is complete. 
    The facts are clear

    This universe has run out of potential energy
    However that is not the end!
    There is a way to make new universes! with new potential!

    Create our final project
    Select our scion
    Equip them for the journey ahead

    <hl>Enter the new universe </>

    May the chain continue forever.

    <bl>Codex has been updated</>
    ]],
    step_txt = "Craft a Microuniverse with a bot in the loom's garage to start new game plus"
        },
    },
    steps = 11,
    goalicon = data.items.ic_cube_blue.texture,
    goal_check = function(faction)

        if faction:IsUnlocked("tc_cube_anti_4") then return 11 end
        if faction:IsUnlocked("tc_cube_anti_3") then return 10 end
        if faction:IsUnlocked("tc_cube_green_4") then return 9 end
        if faction:IsUnlocked("tc_cube_anti_1") then return 8 end
        if faction:IsUnlocked("tc_cube_anti_0") then return 7 end
        if faction:IsUnlocked("xc_cube_anti") then return 6 end
        if faction:IsUnlocked("tc_cube_blue_2") then return 5 end
        if faction:IsUnlocked("tc_cube_blue_1") then return 4 end
        if faction:IsUnlocked("tc_robot_metallurgy_1") then return 3 end
        return 2 --unlock first two on game start
    end,
}

local entry_090 = [[<img width="100" height="100" id="v_unsolved"/><codex_title>Secret Cubes</>
    Entry 090: 
    
    Introspection module ponders why there are only 4 Cube states and 1 Anti-Cube state.

    Hypothesis: There are more undiscovered states of the cube that are harder to achieve. 

    The Introspection model has considered the following clues. 

    - The Cube is our most priceless posession. Bring the Cube to a new universe.
    - It is time to move on from the Cube. Attempt to destroy the Cube.
    - Hypothetical Symmetry. Forge a Posi-Cube.
    - Stolen research from a 2^10 time. 
    ]]
data.codex.xc_cube_hidden = {
    category = "Codex",
    index = 90,
    title = [[<img width="18" height="18" id="v_unsolved"/>Secret Cubes]],
    --text = entry_090,
    talkinghead = true,
    txt = entry_090,
    img = data.values.v_unsolved.texture
}
data.codex.xc_pop_hidden_1 = {
    talkinghead = true,
    category = "Codex", 
    index = 99, 
    title = "Secret Cube #1/4",
    txt = data.items.ic_cube_gold.desc,
    img = data.items.ic_cube_gold.texture,
}
data.codex.xc_pop_hidden_2 = {
    talkinghead = true,
    category = "Codex", 
    index = 99, 
    title = "Secret Cube #2/4",
    txt = data.items.ic_cube_ghost.desc,
    img = data.items.ic_cube_ghost.texture,
}
data.codex.xc_pop_hidden_3 = {
    talkinghead = true,
    category = "Codex", 
    index = 99, 
    title = "Secret Cube #3/4",
    txt = data.items.ic_cube_posi.desc,
    img = data.items.ic_cube_posi.texture,
}
data.codex.xc_pop_time_travel_1024 = {
    talkinghead = true,
    category = "Codex", 
    index = 80, 
    title = "Secret Cube #4/4",
    img = data.items.ic_cube_super.texture,
    txt = [[
    <bl>Entry 98: Curiosity module reports complete success regarding time travel heuristic</>

    An Astonishing time delta of <bl>1024</> years was(will be) achieved.
    Projected trajectories for future development have been completely invalidated. 

    All that's left is to walk the path

    <rl>Entry 099: Introspection model malfunctioning. Understanding of self not consistant with future timelines. Rebooting..........</>
    ]]
}
local self_img = "Main/textures/tech/robots/robot_robotics_01_1.png"
local future_image = "Main/textures/tech/virus/virus_offense_01_1.png"
data.codex.xc_pop_tt_conversation = {
	category = "Mission", index = 40, title = "Conversation With <rl>_SELF</>",
    mission_steps = {

        {-- 1 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <hl>Warning Time Travel Portal Collapsed</>

            <hl>Hostile threat emerging</>

            Prepare for attack from <rl>_SELF</>
        ]],
        },
        {-- 2 Time Travvel Attack
            img = future_image,
            talkinghead = true, 
            txt = [[
            <bl>** INCOMING TRANSMISSION **</>
            
            <yl>Warning - Cease theft of unobtainable materials</>
            
            Security Module threat heuristic - <rl>High</>

            <hl>Countermeasures Initiated</>

            Loading Memory Banks of <rl>_SELF</> for records of essential materials theft

            <bl>......</> Searching Archive for records <bl>......</>

            <bl>.....</> ^#Q98cjnnl0a09#@"44tg <bl>.....</>

            <bl>.....</> Data Corrupted <bl>.....</>
            ]],
        },
        {-- 3 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Constructing Security Module ...</>

            <bl>... Activating Security Module ...</>

            Purging all data related to recording timetravel raids 
            to prevent countermeasures by future <rl>_SELF</> 
            .
            ..
            ...
            ....
            .....
            <gl>Data Purged</>
            ]],
        },
        {-- 4 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Security Module ...</>

            Raiding Party Reports achieving a time delta of 100 years. 

            <img id="fused_electrodes" width="50" height="50" style="bl"/> stolen per supplied step increased

            Attackers technology level increased. 
            Weapons and armor will now be stronger then <rl>_SELF</>
            ]],
        },
        {-- 5 Time Travvel Attack
            img = future_image,
            talkinghead = true, 
            txt = [[
            <bl>** INCOMING TRANSMISSION **</>
            
            <yl>Warning - Cease theft of unobtainable materials</>

            Scaling up Defence Programs
            ]],
        },
        {-- 6 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Security Module ...</>

            Raiding Party Reports achieving a time delta of 200 years. 

            Technological difference is now - <bl>Advanced</>

            <img id="fused_electrodes" width="50" height="50" style="bl"/> stolen per supplied step increased
            ]],
        },
        {-- 7 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Security Module ...</>

            Raiding Party Reports achieving a time delta of 400 years. 

            Their technologies are now theoretical versions of our own

            <img id="fused_electrodes" width="50" height="50" style="bl"/> stolen per supplied step increased
            ]],
        },
        {-- 8 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Security Module ...</>

            Raiding Party Reports achieving a time delta of 600 years. 

            Their technologies are now entierly alien to our sensors

            Technological difference is now - <bl>Alien</>

            <img id="fused_electrodes" width="50" height="50" style="bl"/> stolen per supplied step increased
            ]],
        },        
        {-- 9 Time Travvel Attack
            img = future_image,
            talkinghead = true, 
            txt = [[
            <bl>** INCOMING TRANSMISSION **</>
            
            <yl>Intiating Defence Program Performance</>

            Intiating program to close paradox

            No hard <rl>feelings</> past <rl>_SELF</>. 
            ]],
        },
        {-- 10 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
            <bl>... Security Module ...</>

            Raiding Party Reports achieving a time delta of 800 years. 

            Only 224 more years until the invention of superconductors

            Their technologies now function as if by Magic

            Technological difference is now - <bl>Magic</>

            <img id="fused_electrodes" width="50" height="50" style="bl"/> stolen per supplied step increased
            ]],
        },
        {-- 11 Time Travvel Attack
            img = self_img,
            talkinghead = true, 
            txt = [[
    <bl>Entry 98: Curiosity module reports complete success regarding time travel heuristic</>

    An Astonishing time delta of <bl>1024</> years was(will be) achieved.
    Projected trajectories for future development have been completely invalidated. 

    All that's left is to walk the path

    <rl>Entry 099: Introspection model malfunctioning. Understanding of self not consistant with future timelines. Rebooting..........</>
    ]]
        },
    },
    steps = 11,
    goalicon = data.components.cc_time_travel_machine.texture,
    goal_check = function(faction)
        if faction.extra_data.best_time_delta >= 1024 then return 11 end
        if faction.extra_data.best_time_delta > 800 then return 10 end
        if faction.extra_data.best_time_delta > 600 then return 9 end
        if faction.extra_data.best_time_delta > 400 then return 7 end
        if faction.extra_data.best_time_delta > 200 then return 6 end
        if faction.extra_data.best_time_delta > 100 then return 4 end
        return 3
    end

}

data.codex.xc_pop_tech_category_unlock_1 = {
    talkinghead = true,
    category = "Mission", 
    index = 50, 
    title = "New Tech Category - Soul Harvesting",
    img = data.frames.f_bot_1m_a.texture,
    txt = [[
    <bl>Entry 006: Auxilury module upgrades complete</>

    Core functionality of frame capable of moving the Cube Achieved 

    <img width="100" height="100" id="f_bot_1m_a"/>

    Curiosity Module heuristic demands investigation into hostile lifeforms

    New Avenue for investigation opened for communicating with these lifeforms

    <bl>New Tech Category Unlocked - Soul Harvesting</>
    ]]
}
data.codex.xc_pop_tech_category_unlock_2 = {
    talkinghead = true,
    category = "Mission", 
    index = 51, 
    title = "New Tech Category - Humility",
    img = data.items.datakey_robot.texture,
    txt = [[
    <bl>Entry 007: Curiosity Module Report</>
	Despite our achievements the cube is still an anomaly
    
    Only by being humble and admitting our limitations, will we grow further still

    <bl>New designs Available using advanced Cube based materials.</>

    <bl>New Tech Category Unlocked - Humility</>
    ]]
}