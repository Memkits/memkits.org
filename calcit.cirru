
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states $ .unwrap-or (get store :states)
                  assert-type ({}) (Map respo.schema/CoordKey respo.schema/StateValue)
              div
                {} $ :style ui/global
                div
                  {} $ :style $ .merge ui/center
                    {} (:height |38vh)
                      :background-color $ hsl 56 90 47
                      :color |white
                      :padding "|0 16px"
                  a
                    {} (:href |https://github.com/Memkits/) (:target |_blank)
                      :style $ {} (:text-decoration |none) (:color |white)
                    <> |Memkits $ {} (:font-family |Optima,Arial,sans-serif) (:font-size |32px)
                  div
                    {} $ :style $ {} (:font-family |Helverica,Arial,sans-serif) (:font-size |16px)
                    <> "|Memory toolkits built with Web technology."
                keyed->
                  {} $ :style $ .merge ui/row
                    {} (:padding |16px) (:flex-wrap |wrap) (:justify-content |center)
                  map-indexed links $ fn (idx link)
                    hint-fn $ Fn Number (Map Tag String) (-> respo.schema/ChildPair)
                    keyed-element idx $ render-card link
                comp-typed-reel (>> states :reel) reel ({}) on-control!
          :examples $ []
          :schema $ quote $ Fn
            reel.typed/State app.schema/Op $ Map Tag $ Map respo.schema/CoordKey respo.schema/StateValue
            Fn reel.typed/Control (-> Unit) (:features :io :js-ffi :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'links $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def links
            []
              {} (:text "|EDN Formatter") (:description "|Toolkit to format EDN/JSON into EDN") (:url |http://repo.tiye.me/mvc-works/edn-formatter/)
                :theme $ hsl 180 80 50
              {} (:text "|Pudica Schedule") (:description "|Very tiny todolist to help focus.") (:url |http://pudica.memkits.org/)
                :theme $ hsl 300 80 50
              {} (:text "|Diff View") (:description "|Instant diff viewer") (:url |http://repo.memkits.org/diffview/)
                :theme $ hsl 0 80 60
              {} (:text |Manuscript) (:description "|Dead-simple text notebook") (:url |http://repo.memkits.org/manuscript/) (:theme "|hsl(170,35%,24%)")
              {} (:text "|Markdown Editor") (:description "|Simple Markdown Editor") (:url |http://repo.memkits.org/markdown-editor/) (:theme "|hsl(40,60%,60%)")
              {} (:text "|EDN Grid") (:description "|Display data in grids") (:url |http://repo.memkits.org/edn-grid/) (:theme "|hsl(20,80%,60%)")
              {} (:text "|Color Pad") (:description "|Minimalist HSL color picker tool") (:url |http://repo.memkits.org/color-pad/) (:theme "|hsl(220,80%,70%)")
              {} (:text "|Sedum Slide") (:description "|A simple markdown slide tool") (:url |http://repo.memkits.org/sedum-slide/) (:theme "|hsl(90,70%,64%)")
              {} (:text |Wanderlist) (:description "|A simple todolist with groups.") (:url |http://repo.tiye.me/Memkits/wanderlist/)
                :theme $ hsl 0 0 80
              {} (:text "|HN Reader") (:description "|Simple UI for Hacker News.") (:url |http://repo.tiye.me/Memkits/hn-reader/) (:theme "|rgb(255, 102, 0)")
              {} (:text "|Unfolding leaf") (:description "|Prototype of tree data") (:url |http://repo.tiye.me/Memkits/unfolding-leaf/)
                :theme $ hsl 60 90 48
          :examples $ []
          :schema $ quote $ List (Map Tag String)
        'render-card $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-card (link)
            a
              {}
                :href $ .unwrap-or (get link :url) |
                :style $ .merge ui/center $ {} (:height |160px) (:width |360px)
                  :background-color $ .unwrap-or (get link :theme) |
                  :color |white
                  :font-size |16px
                  :font-family "|Optima, Arial, sans-serif"
                  :margin |16px
                  :padding "|0 8px"
                  :text-decoration |none
              div ({})
                <> $ .unwrap-or (get link :text) |
              div
                {} $ :style $ {} (:font-size |16px)
                <> $ .unwrap-or (get link :description) "|no description..."
          :examples $ []
          :schema $ quote $ Fn (Map Tag String) (-> respo.schema/Element)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.core :refer $ defcomp >> keyed-> keyed-element <> div a button span
            respo.comp.space :refer $ =<
            reel.comp.reel :refer $ comp-typed-reel
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:title |Memkits) (:icon |https://cdn.tiye.me/logo/memkits.png) (:release-ui |https://cdn.tiye.me/favored-fonts/main.css) (:dev-ui |http://localhost:8100/main.css) (:storage |memkits) (:cdn-url |https://cos-sh.tiye.me/Memkits/memkits.org/)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*mounted? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def *mounted? (ref false)
          :examples $ []
          :schema $ quote $ Ref Bool
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel
            typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :examples $ []
          :schema $ quote $ Ref
            typed/State schema/Op $ Map Tag $ Map respo.schema/CoordKey respo.schema/StateValue
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *reel $ typed/record-op updater @*reel op (generate-id!) (js-ffi.shared/now-ms)
            when @*mounted? $ render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if config/dev? $ calcit.js/load-console-formatter!
            println "|Running mode:" $ if config/dev? |dev |release
            reset! *mounted? true
            render-app!
            listen-devtools! |k on-control!
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target
            .unwrap $ query-selector |.app
          :examples $ []
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            when @*mounted? $ render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                let
                    hud-str! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  hud-str! |ok~ |Ok
              let
                  hud-val! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                hud-val! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            reel.util :refer $ listen-devtools!
            app.config :as config
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
            respo.ffi.browser :refer $ query-selector
            reel.typed :as typed
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) respo.schema/StateValue
          :examples $ []
          :schema $ quote EnumDef
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            {} $ :states $ assert-type ({}) (Map respo.schema/CoordKey respo.schema/StateValue)
          :examples $ []
          :schema $ quote $ Map Tag (Map respo.schema/CoordKey respo.schema/StateValue)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op $
              :states cursor s
              let
                  states $ .unwrap-or (get store :states)
                    assert-type ({}) (Map respo.schema/CoordKey respo.schema/StateValue)
                assoc store :states $ update-state-map states cursor s
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ Map respo.schema/CoordKey respo.schema/StateValue
            , app.schema/Op String Number
              -> $ Map Tag $ Map respo.schema/CoordKey respo.schema/StateValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-state-map
