import express from 'express';
import {searchTrips} from '../controllers/bookingController';

const router = express.Router();
router.get('/search', searchTrips);

export default router;