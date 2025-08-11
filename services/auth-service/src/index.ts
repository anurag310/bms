import { app } from './app';
import { swaggerDocs } from './swagger';

const port = process.env.PORT || 4001;
const url = `http://localhost:${port}`;
swaggerDocs(app, Number(port));
app.listen(port, () => {
  console.log('Auth service listening on', url);
});
