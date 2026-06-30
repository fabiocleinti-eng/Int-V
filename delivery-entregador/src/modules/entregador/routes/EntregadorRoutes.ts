import { FastifyInstance, RouteHandlerMethod } from 'fastify'
import { EntregadorController } from '../controllers/EntregadorController'

const controller = new EntregadorController()

export async function entregadorRoutes(fastify: FastifyInstance) {

  // Rotas públicas
  fastify.get('/', controller.listarTodos.bind(controller))
  fastify.get('/disponiveis', controller.listarDisponiveis.bind(controller))
  fastify.get('/status/:pedidoId', controller.buscarStatusPorPedido.bind(controller) as RouteHandlerMethod)
  fastify.get('/:id', controller.buscarPorId.bind(controller) as RouteHandlerMethod)

  fastify.post('/', controller.criar.bind(controller))
  fastify.put('/:id', controller.atualizar.bind(controller) as RouteHandlerMethod)
  fastify.patch('/:id/status', controller.atualizarStatus.bind(controller) as RouteHandlerMethod)
  fastify.delete('/:id', controller.deletar.bind(controller) as RouteHandlerMethod)
}