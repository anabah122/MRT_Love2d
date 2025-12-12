LG = love.graphics

local shader = LG.newShader[[

#ifdef VERTEX
    varying vec4 vert;

    vec4 position( mat4 transform_projection, vec4 vertex_position )
    {
        vec4 vert = transform_projection * vertex_position;
        return vert;
    }
#endif


#ifdef PIXEL

    varying vec4 vert;
    uniform Image MainTex;

    //If you wish to get the arguments that are passed to the single-canvas version (vec4 effect), 
    //see the built-in Shader Variables. color will be in VaryingColor, 
    //texture_coords will be in VaryingTexCoord and screen_coords is in love_PixelCoord. 
    //And if you wish to access the texture used in the drawing operation, 
    //you can do that by defining a uniform texture (of the appropriate type) named MainTex or by sending it yourself via Shader:send.

    void effect() 
    {
        vec4 col = Texel( MainTex , VaryingTexCoord.xy );

        love_Canvases[0] = vec4( col.y,col.z, 0 , 1 ) ;
        love_Canvases[1] = vec4( col.z, 0 ,col.y, 1 ) ;
        love_Canvases[2] = vec4( vert.a ) ;
    } 

#endif
]]


local scene = love.graphics.newCanvas(200,200)
local light = love.graphics.newCanvas(200,200)
local depthcanv = love.graphics.newCanvas(200,200, {format="depth24", readable=true})
local setup = { scene, light, depth = true , depthstencil = depthcanv }

local tex = LG.newImage( 'tex.jpg' )


function love.draw()

	LG.setDepthMode( "lequal", true  )

	LG.setCanvas( setup )
	LG.clear( 0, 0, 0, 1 )
	LG.setShader(shader)

	LG.draw(tex)

    LG.setCanvas()
    LG.setShader()

    LG.clear( 0, 0, 0, 1 )
    
    LG.draw( tex , 0,0 )
    LG.draw( scene, 200,0 )
    LG.draw( light , 0,200 )
    LG.draw( depthcanv , 200,200 )

end