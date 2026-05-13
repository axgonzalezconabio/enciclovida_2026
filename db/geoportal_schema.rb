# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_13_163908) do
  create_schema "topology"

  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"
  enable_extension "postgis"
  enable_extension "topology.postgis_topology"

# Could not dump table "anp" because of following StandardError
#   Unknown type 'geometry(MultiPolygon,4326)' for column 'geom'


# Could not dump table "ecorregiones" because of following StandardError
#   Unknown type 'geometry(MultiPolygon,4326)' for column 'geom'


# Could not dump table "estados" because of following StandardError
#   Unknown type 'geometry(MultiPolygon,4326)' for column 'geom'


# Could not dump table "geo_snib" because of following StandardError
#   Unknown type 'geometry(Point,900913)' for column 'geom_m'


  create_table "public.isp_snib", id: false, force: :cascade do |t|
    t.string "categoriainfraespecievalida", limit: 50
    t.string "clasevalida", limit: 50
    t.string "especievalida", limit: 100
    t.string "especievalidabusqueda", limit: 100
    t.string "familiavalida", limit: 50
    t.string "generovalido", limit: 50
    t.string "grupobio", limit: 50
    t.integer "ispid", null: false
    t.string "ordenvalido", limit: 50
    t.string "phylumdivisionvalido", limit: 50
    t.string "reinovalido", limit: 50
    t.integer "spid"
  end

# Could not dump table "municipios" because of following StandardError
#   Unknown type 'geometry(MultiPolygon,4326)' for column 'geom'


  create_table "public.sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "public.snib", id: :integer, default: -> { "nextval('snib_ev_id_seq'::regclass)" }, force: :cascade do |t|
    t.integer "altitudmapa", limit: 2
    t.string "anp", limit: 250
    t.integer "anpid"
    t.string "categoriataxonomica", limit: 50
    t.string "coleccion", limit: 150
    t.string "colector", limit: 512
    t.string "comentarioscatvalido", limit: 1024
    t.integer "ecorid"
    t.text "ejemplarfosil"
    t.text "endemismo"
    t.integer "entid"
    t.string "especievalidabusqueda", limit: 100
    t.string "estadomapa", limit: 50
    t.string "estadooriginal", limit: 60
    t.string "exoticainvasora", limit: 50
    t.string "fechacolecta", limit: 10
    t.boolean "geoportal"
    t.string "idejemplar", limit: 32
    t.string "idnombrecatvalido", limit: 50
    t.string "idnombrecatvalidoorig", limit: 50
    t.integer "incertidumbrexy"
    t.string "institucion", limit: 255
    t.float "latitud"
    t.string "localidad", limit: 2048
    t.float "longitud"
    t.string "municipiomapa", limit: 80
    t.string "municipiooriginal", limit: 100
    t.integer "munid"
    t.text "nivelprioridad"
    t.string "nom059", limit: 512
    t.string "paiscoleccion", limit: 50
    t.string "paismapa", limit: 50
    t.string "paisoriginal", limit: 60
    t.string "prioritaria", limit: 100
    t.text "probablelocnodecampo"
    t.string "proyecto", limit: 50
    t.string "regionmarinamapa", limit: 100
    t.integer "tipocoleccion", limit: 2, default: 1, null: false
    t.string "urlejemplar", limit: 255
    t.string "urlorigen", limit: 255
    t.string "urlproyecto", limit: 255
    t.index ["anpid"], name: "idx_snib_ev_anpid"
    t.index ["categoriataxonomica"], name: "idx_snib_ev_categoriataxonomica"
    t.index ["coleccion"], name: "idx_snib_ev_coleccion"
    t.index ["ejemplarfosil"], name: "idx_snib_ev_ejemplarfosil"
    t.index ["entid"], name: "idx_snib_ev_entid"
    t.index ["idejemplar"], name: "idx_snib_ev_idejemplar"
    t.index ["idnombrecatvalido"], name: "idx_snib_ev_idnombrecatvalido"
    t.index ["munid"], name: "idx_snib_ev_munid"
    t.index ["probablelocnodecampo"], name: "idx_snib_ev_probablelocnodecampo"
    t.index ["tipocoleccion"], name: "idx_snib_ev_tipocoleccion"
  end

  create_table "public.snib_descargas", id: false, force: :cascade do |t|
    t.integer "altitudmapa", limit: 2
    t.integer "aniocolecta", limit: 2
    t.string "anp", limit: 250
    t.integer "anpid"
    t.text "autorvalido"
    t.string "calificadordeterminacion", limit: 100
    t.string "categoriainfraespecie", limit: 50
    t.string "categoriainfraespecie2", limit: 50
    t.string "categoriainfraespecie2valida", limit: 50
    t.string "categoriainfraespecievalida", limit: 50
    t.string "categoriataxonomica", limit: 50
    t.string "cites", limit: 512
    t.string "clasevalida", limit: 50
    t.string "coleccion", limit: 150
    t.string "colector", limit: 512
    t.string "comentarioscatvalido", limit: 1024
    t.integer "diacolecta", limit: 2
    t.integer "ecorid"
    t.text "ejemplarfosil"
    t.text "endemismo"
    t.integer "entid"
    t.string "especie", limit: 100
    t.string "especievalida", limit: 100
    t.string "especievalidabusqueda", limit: 100
    t.string "estadomapa", limit: 50
    t.string "estadooriginal", limit: 60
    t.string "exoticainvasora", limit: 50
    t.string "familia", limit: 50
    t.string "familiavalida", limit: 50
    t.string "fechacolecta", limit: 10
    t.text "formadecitar"
    t.string "genero", limit: 50
    t.string "generovalido", limit: 50
    t.boolean "geoportal"
    t.string "grupobio", limit: 50
    t.string "idejemplar", limit: 32
    t.string "idnombrecatvalido", limit: 50
    t.integer "incertidumbrexy"
    t.string "institucion", limit: 255
    t.string "iucn", limit: 1024
    t.float "latitud"
    t.string "licenciauso", limit: 255
    t.string "localidad", limit: 2048
    t.float "longitud"
    t.integer "mescolecta", limit: 2
    t.string "municipiomapa", limit: 80
    t.string "municipiooriginal", limit: 100
    t.integer "munid"
    t.text "nivelprioridad"
    t.string "nom059", limit: 512
    t.string "numcatalogo", limit: 100
    t.string "numcolecta", limit: 100
    t.string "obsusoinfo", limit: 512
    t.string "ordenvalido", limit: 50
    t.string "paiscoleccion", limit: 50
    t.string "paismapa", limit: 50
    t.string "paisoriginal", limit: 60
    t.string "phylumdivisionvalido", limit: 50
    t.string "prioritaria", limit: 100
    t.text "probablelocnodecampo"
    t.text "procedenciaejemplar"
    t.string "proyecto", limit: 50
    t.string "regionmarinamapa", limit: 100
    t.string "reinovalido", limit: 50
    t.string "subgrupobio", limit: 250
    t.date "ultimafechaactualizacion"
    t.string "urlejemplar", limit: 255
    t.string "urlorigen", limit: 255
    t.string "urlproyecto", limit: 255
    t.string "version", limit: 7
    t.index ["idnombrecatvalido"], name: "snib_descargas_idnombrecatvalido_idx"
  end

# Could not dump table "snib_orig" because of following StandardError
#   Unknown type 'geometry(Point,4326)' for column 'the_geom'


  create_table "public.snibmapas", id: false, force: :cascade do |t|
    t.integer "anpid"
    t.integer "ecorid"
    t.integer "entid"
    t.integer "geoid"
    t.string "idejemplar", limit: 32
    t.integer "munid"
    t.index ["geoid"], name: "snibmapas_geoid_idx"
    t.index ["idejemplar"], name: "snibmapas_idejemplar_idx"
  end

  create_table "public.solid_cache_entries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.string "key", null: false
    t.binary "value", null: false
    t.index ["expires_at"], name: "index_solid_cache_entries_on_expires_at"
    t.index ["key"], name: "index_solid_cache_entries_on_key", unique: true
  end

  create_table "public.sp_snib", id: false, force: :cascade do |t|
    t.string "clasevalida", limit: 50
    t.string "especievalidabusqueda", limit: 100
    t.string "familiavalida", limit: 50
    t.string "generovalido", limit: 50
    t.string "grupobio", limit: 50
    t.string "ordenvalido", limit: 50
    t.string "phylumdivisionvalido", limit: 50
    t.string "reinovalido", limit: 50
    t.integer "spid", null: false
  end

  create_table "public.spatial_ref_sys", primary_key: "srid", id: :integer, default: nil, force: :cascade do |t|
    t.string "auth_name", limit: 256
    t.integer "auth_srid"
    t.string "proj4text", limit: 2048
    t.string "srtext", limit: 2048
    t.check_constraint "srid > 0 AND srid <= 998999", name: "spatial_ref_sys_srid_check"
  end

  create_table "public.users", force: :cascade do |t|
    t.string "apellido"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.integer "failed_attempts", default: 0
    t.string "first_name"
    t.string "grado_academico"
    t.string "institucion"
    t.string "institution"
    t.string "last_name"
    t.datetime "locked_at"
    t.string "nombre"
    t.text "observations"
    t.string "password_digest", null: false
    t.integer "rol_id"
    t.datetime "updated_at", null: false
    t.string "usuario"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "public.sessions", "public.users"

  create_table "topology.layer", primary_key: ["topology_id", "layer_id"], force: :cascade do |t|
    t.integer "child_id"
    t.string "feature_column", null: false
    t.integer "feature_type", null: false
    t.integer "layer_id", null: false
    t.integer "level", default: 0, null: false
    t.string "schema_name", null: false
    t.string "table_name", null: false
    t.integer "topology_id", null: false

    t.unique_constraint ["schema_name", "table_name", "feature_column"], name: "layer_schema_name_table_name_feature_column_key"
  end

  create_table "topology.topology", id: :serial, force: :cascade do |t|
    t.boolean "hasz", default: false, null: false
    t.string "name", null: false
    t.float "precision", null: false
    t.integer "srid", null: false

    t.unique_constraint ["name"], name: "topology_name_key"
  end

  add_foreign_key "topology.layer", "topology.topology", name: "layer_topology_id_fkey"
end
