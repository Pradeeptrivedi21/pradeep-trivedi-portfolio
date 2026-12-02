import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'project_mockup_visual.dart';

class EcosystemScene extends StatelessWidget {
  const EcosystemScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: _PhoneMock('Customer', true)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Icon(
            Icons.sync_alt_rounded,
            size: 14,
            color: AppColors.primaryAccentHover,
          ),
        ),
        Expanded(child: _PhoneMock('Partner', false)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Icon(
            Icons.sync_alt_rounded,
            size: 14,
            color: AppColors.primaryAccentHover,
          ),
        ),
        Expanded(child: _PhoneMock('Driver', false)),
      ],
    );
  }
}

class _PhoneMock extends StatelessWidget {
  const _PhoneMock(this.label, this.primary);

  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return MockupFrame(
      highlighted: primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MockupPillTag(label, blue: primary),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MockupBar(height: 18, blue: true),
              SizedBox(height: 6),
              MockupBar(width: 44),
              SizedBox(height: 4),
              MockupBar(width: 30),
            ],
          ),
          const MockupBar(height: 12),
        ],
      ),
    );
  }
}

class FintechScene extends StatelessWidget {
  const FintechScene({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MockupFrame(
          highlighted: true,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MockupPillTag('Wallet Balance', blue: true),
                    SizedBox(height: 6),
                    MockupBar(width: 76, height: 10, blue: true),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryAccentSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 16,
                  color: AppColors.primaryAccentHover,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Expanded(
          child: MockupFrame(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  MockupBar(width: 84),
                  MockupBar(width: 36, blue: true),
                ]),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  MockupBar(width: 68),
                  MockupBar(width: 32),
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class MarketplaceScene extends StatelessWidget {
  const MarketplaceScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(child: _ProductTile(blue: true)),
                    SizedBox(width: 6),
                    Expanded(child: _ProductTile(blue: false)),
                  ],
                ),
              ),
              SizedBox(height: 6),
              Expanded(
                child: Row(
                  children: [
                    Expanded(child: _ProductTile(blue: false)),
                    SizedBox(width: 6),
                    Expanded(child: _ProductTile(blue: true)),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: MockupFrame(
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MockupPillTag('Cart', blue: true),
                MockupBar(width: 56),
                MockupBar(width: 42),
                MockupBar(height: 16, blue: true),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.blue});

  final bool blue;

  @override
  Widget build(BuildContext context) {
    return MockupFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 18,
            decoration: BoxDecoration(
              color: blue ? AppColors.primaryAccentSoft : AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const MockupBar(width: 40),
        ],
      ),
    );
  }
}

class EnterpriseScene extends StatelessWidget {
  const EnterpriseScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        SizedBox(
          width: 64,
          child: MockupFrame(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MockupBar(width: 40, blue: true),
                MockupBar(width: 36),
                MockupBar(width: 42),
                MockupBar(width: 30),
              ],
            ),
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: MockupFrame(
                      highlighted: true,
                      child: MockupBar(height: 16, blue: true),
                    ),
                  ),
                  SizedBox(width: 6),
                  Expanded(child: MockupFrame(child: MockupBar(height: 16))),
                ],
              ),
              SizedBox(height: 8),
              Expanded(
                child: MockupFrame(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      MockupBar(height: 7, blue: true),
                      MockupBar(height: 7),
                      MockupBar(height: 7),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SapRbacScene extends StatelessWidget {
  const SapRbacScene({super.key});

  @override
  Widget build(BuildContext context) {
    return const MockupFrame(
      highlighted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              MockupPillTag('SAP APIs', blue: true),
              MockupPillTag('RBAC', blue: true),
              MockupPillTag('Vendor'),
            ],
          ),
          MockupBar(width: 140, height: 8),
          Row(
            children: [
              Expanded(child: MockupBar(height: 22, blue: true)),
              SizedBox(width: 8),
              Expanded(child: MockupBar(height: 22)),
              SizedBox(width: 8),
              Expanded(child: MockupBar(height: 22)),
            ],
          ),
          MockupBar(width: 110),
        ],
      ),
    );
  }
}
