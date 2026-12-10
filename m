Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924473;
	b=wlAY0oYi0YsooFhk6ONfHnx0AZW3MEkii6KHgUmxQ+WWzB96n8XaFtbD7gz4rpt3t8Lx
	 vy3hjTwNeHOa12tC5g7WgeplDcVA20QFmYAoKAcjuaQ85ADrUM2/thY1QYPPQ9Q6AMjpP
	 TSVEG99VAflCSRImqaxJZlXZtNfP1zSkWZHekBZ7200aARYFHeUQVxsI2qbKN3VhqPj5C
	 F/fv797GkbCFztocDD4ocZgUo+pbCKSFxstfsOQKyPizD1idbWG9F7PXQcDBG/wUPdniB
	 r6IEq70HqhOvBZaFUVdw1gOEFknIO8PSHUFOVDHflygYcXRjn2EZo2ikqgvWX1iwmaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924473;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QLtzdk9QXwSwOpgYS6r2EyiYYOcMpYp0vJKOdqen3Cs=;
	b=QN7wZgu+Ej4RAsD76zQVTTpaZnTjIk7NlSwtdaQ/A8bIo+i9dyKSWocxheme6gxLBz7J
	 YBF6yfU3YulNdVWAMcTboN9kFlMu8wDMLaFCd6klsCoQ+FS9h+AXbKFrh1FA9bF4JnbC8
	 HqJnocsFDDmpFLcx3cPUl5zTLYEIhpuzBNpavsYYvQ/l6Pyxpeb6jBiLeLUHG3nC9zUtV
	 /soqhDXYB2UuG9t1fY/LvwcLV+0mkz5zmXWXruOpSJ5PJcWcRu4il1ia4Smkh0+rveYFU
	 Zp2BmU6GnAzJmF20fyFyAhkRmmoIQkSEKfLyeuWcGc/HaOQqA5DEmASo5UfAhNPZ0HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="V/pIuUX+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013055.outbound.protection.outlook.com [40.107.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25501606A32F;
	Thu, 10 Dec 2026 17:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25501606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V/pIuUX+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gUMSJsFiXp0+98KAIX0aHXYsXwA+orbx5FtJ38sTirLftQ2gcO/RP1EoDCFf9iLOMAsWox72pr3WBrdlCF5G/UgS/LoZiF1xd843uU3JYWYth1I/8EgwTbpgR10C2/cBMCsDwA6bJ+WCFg74ea1RbllMTZSELBf3NyUoth8i2IY6amaKO5ZK8rygM6zh5aNM86vFvvlSXA3XDarotZPZLPGZ0OPrNs7xI7mU0F7ML5N8+cy9V+OULACufXe5jD5T1+Q50tGPL2EZnzF+nlURvw46kdRJbi1wQwiIdRAXzsiZPvMA93Thyp9mxi1HmLPC9Cpoc2jNpq1OTkMF0hkiAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLtzdk9QXwSwOpgYS6r2EyiYYOcMpYp0vJKOdqen3Cs=;
 b=jRac9iGD19WDhGUVNCnySwG1FDCc2R9oePfp//YU+UWk/ZtXEhgu0tMSjT2bSPdGyUSPnhSGgM02DAcEBAbPAXiAUk0dPS2nAY1n+9ek19Ufg6Ti2OycdraFTaFKuXwJkTqgKTXBhGMF1fEWYWAgiYQlb48b4R36L1X9Qm62qxBcIfEQizXyM1RMoY17cc+NiFXGdGSwbwffFLvf8BvvU7OloTP04pZhGkNm3PRSM/dfC5BVNrvk4WKJYkhQPIzvRT4U8hSIu6N5OmTzz+O5GgmTO+3F6nQr4zZQcQniWVVFDQKRdrGsZHpVDuRj+TBVvL7TsL+VitWZM75tX7Q1Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QLtzdk9QXwSwOpgYS6r2EyiYYOcMpYp0vJKOdqen3Cs=;
 b=V/pIuUX+3LAISemotEEPrTH3hcNwyAK0DnjbJ7NAp+SN8us1NxYao9V1uY1JnYd0vDiWQFfniG+1TszxMcen9znLT0OE7QC5p4sMt5wNJVF4rWOWLeaDGK7JHIe/QxFKfF0BhnIIzb42HzOnHrwESz1BFSJYYwIv6ll3j0RnPFs=
Received: from DS7P220CA0074.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::9) by
 SA3PR12MB8761.namprd12.prod.outlook.com (2603:10b6:806:312::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:41:02 +0000
Received: from CY7PEPF000000ED.namprd04.prod.outlook.com
 (2603:10b6:8:259:cafe::25) by DS7P220CA0074.outlook.office365.com
 (2603:10b6:8:259::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 17:41:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY7PEPF000000ED.mail.protection.outlook.com (10.167.247.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 17:41:02 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:40:50 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 11:40:49 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<linux-doc@vger.kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>, "Kiryl
 Shutsemau" <kas@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	<linux-kernel@vger.kernel.org>, Mike Rapoport <rppt@kernel.org>,
	<linux-mm@kvack.org>, <linux-efi@vger.kernel.org>,
	<Pankaj.gupta.linux@gmail.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>, Dave Hansen <dave.hansen@intel.com>
Subject: [PATCH v4] Documentation: kernel-parameters: warn about mem= and memmap=
Date: Thu, 10 Dec 2026 11:40:49 -0600
Message-ID: <20261210174049.277095-1-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000ED:EE_|SA3PR12MB8761:EE_
X-MS-Office365-Filtering-Correlation-Id: c51973a2-d1f6-402f-fb65-08df56e4c259
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sVow9jiWdou9jHRWlOcr4fu4jU2PS0V8pHf9+KOTXgryMZ7ROBVAw6nutKWlfLyQuF6KgHGxV4M9XbrSw/fTxOBvmGCezn5HGhm3YPaw0vKb2xUdOU2yvNUomWOCcraJEk1BgZLtZWeWnRQC/rVxptdp+GEcSX2UHo1+AE+a7AFHnkpo6RfGNnHqE1o3VkJCQKvq5gj45cK6w6sM8RZPanaVoMKsco/R9t9gubWF0+N4xSR0wZoJXHIg+ExmiCil93FKZRm9ehK74r6VWktetWutvql8zX5se5bumnOPqdvPwSOKV8XM5aWI479w4aerAlJJrxHZYfHK3gHThyI4JhSowaKwF0tUU64dRLeZ2Mia372xerVSMjFRa6/myOMqqyKqrSprvtLY6h4gdcY3Zj2pBthpDspTjw+/Fsujj5BUBNgAoDsVNVe5dxx7bYJk3J5K4mXNwT8q55DZZQITmNwOnlJvubhSsVF6R1pHJmzHCpCAMmlbejiiMtaLkNADuCnICayUBaULeeUGLoLcjEI9BCKnJPMBxLwL3AplY9kL8obYb4kl64rmJUH/CMDuaFai3H98qS3BpONpjFEcbcnrhuqw+HKSfGab3nZIDbmd11EcWR+z3wN2d4otmv+vFpusZKynX0w7aKXzlblE1Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aU3621vOMzDot7Qd6xAgaUwfHfToK/OXF8CLwb71maGTUbfWx2k/oI8H7bLhb8kS+L9VKUo32pf4+aJSc9Lm9v5hUptjE60HfmRC2uPCGLKgG+rF8G3+0jjh2K0QCCyqbGdWGv+S6Tt9zQeAO/WTZsjruOM5xpwqkAWqNMPNvHlb/ueSUSEF7Y98OZbcdvR04Z0Wpl/dfruck4i2mwGdd0vTQ0qdBuwpUJa7jzunU2mylRtJGnn450bj+L+ob5cN86bdTeGwOTmAiHqY9VamMkeXjYA7L5x8NHh3OR/RlLA2aESHHbshXy5ZBl6B0bhw1Miq9TwQ280Azfd2oVxrMZCk7nobsb7hMkXeONW1feI8Qt+5gKbugiushmXglxopIATkxu80H2Xw4zAmwxLX7VrExuXlo9rD0GL4GMbO56X8fyCnOeG/fRmSc3mMKB7+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:41:02.2204
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c51973a2-d1f6-402f-fb65-08df56e4c259
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000ED.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8761

mem= and memmap= change the memory map the kernel got from the firmware.
Other descriptions of the same memory, provided by the firmware or built
earlier in boot, are not updated and can end up inconsistent with it.

Confidential guests (SEV-SNP, TDX) are one example. The EFI stub builds
the unaccepted memory bitmap before the command line is parsed, and
memmap= and mem= edit the E820 table only afterwards. accept_memory()
accepts whole units (2 MiB on x86), so on SEV-SNP it can touch a memmap=
hole, which is not mapped, and crash the guest early in boot. TDX accepts
by physical address and does not fault. The bitmap cannot follow these
options in the current design, as a unit cannot be half accepted.

Instead of handling every such case, document that these options can
and will break things.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
Suggested-by: Dave Hansen <dave.hansen@intel.com>
Suggested-by: Ard Biesheuvel <ardb@kernel.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
    v4:
     - Make the changelog general, with confidential guests as an
       example (Mike).
     - Update the subject to match the diff (Sashiko).
     - Add Acked-by from Mike.
    v3: https://lore.kernel.org/all/20261204105341.252273-1-pankaj.gupta@amd.com/
    v2: https://lore.kernel.org/all/20261203113547.250526-1-pankaj.gupta@amd.com/
    v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/

 Documentation/admin-guide/kernel-parameters.txt | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..a8617544b225 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3915,6 +3915,8 @@ Kernel parameters
 			 the hypervisor, then assigned to KVM guests.
 			4 to limit the memory available for kdump kernel.
 
+			This option can and will break things.
+
 			[ARC,MICROBLAZE] - the limit applies only to low memory,
 			high memory is not affected.
 
@@ -3971,6 +3973,9 @@ Kernel parameters
 			Example:
 				memmap=100M@2G,100M#3G,1G!1024G
 
+			This option and the other memmap= variants can and will
+			break things.
+
 	memmap=nn[KMG]#ss[KMG]
 			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
 			Region of memory to be marked is from ss to ss+nn.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1

