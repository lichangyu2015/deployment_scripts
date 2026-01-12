tee ./install.log ;
warnings ;

\. physical/install_physical.sql
\. logical/install_logical.sql
\. physical/infoservice_mini_init.sql