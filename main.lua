io.stdout:setvbuf("no") -- flush immédiat

local timer = 0
local timerMax = .5
local animations = {walk = 1, jump = 2, idle = 3}
local animCur = animations.walk

function love.load()
	image = love.graphics.newImage('sprite.png')

	largeur, hauteur = image:getDimensions()
	tailleQuad = 50
	quad = {}

	for y = 1, hauteur/tailleQuad do
		quad[y] = {}
		for x = 1, largeur/tailleQuad do 
			quad[y][x] = love.graphics.newQuad((x-1)*tailleQuad, (y-1)*tailleQuad, tailleQuad, tailleQuad, image)
		end
	end

	curr = 1
end

function love.update(dt)
	timer = timer + dt

	if timer >= timerMax then 
		timer = 0
		curr = curr % #quad[1]
		curr = curr + 1
	end
end

function love.draw()
	love.graphics.print("time : "..timer, 1, 1)
	love.graphics.print("curr : "..curr, 1, 30)
	love.graphics.print("anim : "..animCur, 1, 60)
	
	love.graphics.draw(image, quad[animCur][curr], 300, 300)
	
end

function love.keypressed(key)
	if key == 'escape' then love.event.quit() end
	if key == 'space' then 
		animCur = animCur + 1
		curr = 1
	end
end