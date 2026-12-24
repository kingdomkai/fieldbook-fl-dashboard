FROM nginx:alpine

ENV PORT=8080

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY dist/ /usr/share/nginx/html/

EXPOSE 8080

# Official nginx image substitutes ${PORT} from the environment into the template.
CMD ["nginx", "-g", "daemon off;"]
