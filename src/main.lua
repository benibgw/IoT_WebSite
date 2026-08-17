local config = require('config.config')

local server = config.pegasus:new({
    host = config.host,
    port = config.port,
    location = config.location
})

server:start(function(request, response)
    local path = request:path()
    local templatesPath = server.location .. '/templates'

    for file in config.lfs.dir(templatesPath) do

        if file ~= '.' and file ~= '..' then

            local filename = '/' .. file

            if path == filename then

                local filepath = templatesPath .. filename
                local html = io.open(filepath, 'r')

                if not html then
                    response:statusCode(500)
                    response:contentType('text/html')
                    response:write('<h1>Erro ao abrir o arquivo</h1>')
                    return
                end

                local content = html:read('*a')
                html:close()

                response:statusCode(200)
                response:contentType('text/html')
                response:write(content)

                return
            end
        end
    end

    response:statusCode(404)
    response:contentType('text/html')
    response:write('<h1>404 - Not Found</h1>')
end)
