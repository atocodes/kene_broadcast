import "package:ato_designs/feature/settings/presentation/bloc/settings_bloc.dart";
import "package:ato_designs/feature/settings/presentation/bloc/settings_event.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

class SettingsBtn extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _channelIdController = TextEditingController();

  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => showDialog(
        context: context,
        builder: (_) => Dialog(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    "Settings",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .5,
                    child: TextFormField(
                      controller: _channelIdController,
                      decoration: InputDecoration(
                        hintText: "@atocodes",
                        labelText: "Channel User Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: ()  {
                      try {
                        print("DONE");
                        context.read<SettingsBloc>().add(
                          SetTelegramChannelIdEvent(
                            channel_id: _channelIdController.text,
                          ),
                        );
                        Navigator.of(context).pop();
                      } catch (e) {
                        print(e.toString());
                      }
                    },
                    child: Text("Save Settings"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      icon: Icon(Icons.settings),
    );
  }
}
