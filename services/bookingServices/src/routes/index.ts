import bookingRoute from './bookingRoute';
import express from 'express'
const routes = express.Router();

const defaultRoutes = [{
    path:'/booking',
    route: bookingRoute
}]

defaultRoutes.forEach((route) => {
    routes.use(route.path, route.route);
});
export default routes;