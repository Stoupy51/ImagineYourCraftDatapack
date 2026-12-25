
# Imports
from beet import ProjectConfig
from stewbeet.continuous_delivery import load_credentials, upload_to_github
from stewbeet.utils import get_project_config

cfg: ProjectConfig = get_project_config()
upload_to_github(load_credentials("~/stewbeet/credentials.yml"), {
	"project_name": "ImagineYourCraftDatapack",
	"version": cfg.version,
	"build_folder": cfg.output,
	"endswith": [".zip"],
})

