import scheduleRoute from './scheduleRoute';
import express from 'express'
const routes = express.Router();

const defaultRoutes = [{
    path:'/schedule',
    route: scheduleRoute
}]

defaultRoutes.forEach((route) => {
    routes.use(route.path, route.route);
});
export default routes;