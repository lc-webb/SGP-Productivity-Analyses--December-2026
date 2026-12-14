library(httr)
library(jsonlite)
library(this.path)
library(readr)
library(dplyr)

setwd(this.dir())

api_data <- POST("https://sgp-search.io/api/v1/post",
                 body = toJSON(list(
                   type ="samples",
                   filters = list("interpreted_age" = c(400,2050)),
                   show = c("fe_carb_seq","fe_mag_seq","fe","fe_ox_seq","fe_py","fe_hr","fe_py_fe_hr",
                   "fe_avs","fe_hr_fe_t","fe_hcl","tot_c","toc","tic","delta_c13_org","delta_c13_carb",
                   "delta_o18_carb","carb","n","delta_n15","cn_ratio","p","p_auth_seq","p_mag_seq","p_org_seq",
                   "p_inorg","p_fe2_seq","p_det_seq","p_fe1_seq","ag","alu","ars","au","bi","be","ba","b","ca","cr","cd",
                   "cs","ce","cu","co","dy","ga","hg","k","hf","ge","in","gd","eu","er","ho","la","mn","nb","li","mo",
                   "nd","ir","lu","mg","na","os","pr","ni","pb","sc","pd","rb","re","s","si","sr","se","sn",
                   "ta","ti","th","te","tb","sm","sb","pt","tl","tl_auth","tm","u","y","w","v_auth","v","yb","zn","zr",
                   "ree","rey","hree","mree","lree","loi","cia","alternate_name","igsn","height_meters","site_type","country",
                   "sample_type","section_name","state_province","coord_lat","site_desc","coord_long","craton_terrane",
                   "basin_type","basin_name","meta_bin","collector","earliest_date","latest_date","verb_strat_unit",
                   "environment_bin","strat_unit","environment_notes","is_turbiditic","biostrat_verb","geol_age","age_verb",
                   "lithology_name","lithology_class","lithology_comp","lithology_text","lithology_notes","color_name",
                   "sedstruct_name","fossil_verb","interpreted_age","interpreted_age_notes","min_age","max_age","data_source",
                   "project_type","project_name","sample_notes","analysis_ref_short")
                 ), auto_unbox = TRUE),
                 content_type_json())

status_code(api_data) # 200 means it worked, 404 means something went wrong

data <- fromJSON(rawToChar(api_data$content))

summary(data)
colnames(data)

names(data) <- make.names(names(data), unique = TRUE) # make names vectors to make rest of code usable for people who downloaded through SGP GUI

data <- type.convert(data, as.is = TRUE) # convert data from characters to appropriate type (numeric)

summary(data)
colnames(data)

write_csv(data, "phase2_2050_400_data.csv")

