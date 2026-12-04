Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381631;
	b=rtAXJt3WUzp/h4ZO+KtU2DKmsHzn4PqwSCyQASRS52k1uJZqjGFWK90SaOJOqpYbfPga
	 XfVMwSmIk/2L2khRAp5lbmybCwtzBlIRfjuSdydI4zHoqOsH3E5KhzswQAkCmUuRd6D3P
	 YSPCirWYIlINDCss3xrGzDKuK2dOZJPBl6eSoCj8ABJcjwTZTF/eNoB5o9KQ/MMoJlDtC
	 s0Zxfz7nsa5CBof8EQhn9EW69LvL3n5Jmc8j5Uhnn8kSI1gC+kt/TcdvN3bfJwrYz4tF9
	 ll3GLFW6USs7z52DbOyyKxIYRa1mKJ2P9wsi+u1Lk5UNCOw65VqINcPWkCDjkFyIKqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381631;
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
	bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
	b=pvq3kukm3Yatfg6QhGy5wEqt4IY6tUVTulMdLcBUKAaTn6JNojrgaIdBaOZIF+gEVrSx
	 KP0X9lALrSbaPY4yc1v/YtapZAzh7BYnWg3/5lsMJOR9DkLSZvA53QsKtBKgaW7egEj8X
	 LthcJuF8mWrqks2otA7UhoSnRmwyOyP3uTfEDmcs4nrgvpIbroZFWDPTT7MMUndvTC08l
	 zWDU06xNB28pQKqOWsUA/uDsu5uhHI7XVeTgy6G4oGWSWTkVQu0abctziRaPDI+eme6Kd
	 s01FiilT/G/PynU0LfVsbgN4vI5ALfdN2t0427Y085qTdob6db+IJ+X1kodX49y8qzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sqfZhloy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.2
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010002.outbound.protection.outlook.com [52.101.193.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6875B606A322;
	Fri,  4 Dec 2026 10:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6875B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sqfZhloy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCal31GzKc51H/mePeVl7ggzSyRfOUV6gZSEQCHcQa9AOGJu1N3cegrY46jrPC+Jz5dckoO4OWVZT6Tg3DIv58eR87VObtiDMBOGgq03zFJtpP2R/rOPqqPvT3mVAzY24UIZcJFizjLYv4FmlSkDYvV+6JDt4gj1RWkL5H+jGi+6ClsktU4I8/EZ19pSVhBXyvDuZ1H4QBngr2XZopdLDwmTjKlf7k6JLtEo/P18Dfrxz5e+qAVnHAhiV42p0g9gNtqcNYfoFQrAo5URvLqKQWs6xzKYX/boOYRgTSJBQqGLQZd7RNjk3OEEgOVkUHg5Or6Jm4BBrTdetvto6X4W7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
 b=gK0/oSScfR1FU71lMEvKb0BmcYcbQ7FAqXgwOazYKAcR21MKhOiqLu80dZc3gquiwDekPMBkfTv+AQv8DR6MkWFyBVdZIj6UAv+nR6M050+XSF6bd4R6TTEYlEjCUz7o466qv4TVPoNU/0zFUx2hibdq4+coJHr/gVCzGT98lBh3HXPfx1wgkbNy4lUqSdqa+ZYGu8aNAoLNwjw14twvHdr0g6ZM8V0SUh/YiF31JKGjd4kpS/wjq1SFCt2sVeQnuKrB2I1Mr/35oOeSPvkqqSRbSAEh1+kpFrcwIMjBLXDmx1SLZLf1DMfw+RoxCAKIF5c1dEXe3ZkAs0FIAGYy1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
 b=sqfZhloySknHqJ/djPQeDRh6U0ka7ak0Y2vxg7aSIfYTHnkDCNHITk46cNJfxbUMxLCT1h58y5Wrsiu58cs2rRVy2ksKqO8vqsHo7hgJfbG2zMSE5DwQ0bp0GOjdNDn/UGymq/ZAMlWAb5ZobjQ5svagyFQEhbKPph/t5KpEQY4=
Received: from PH0PR07CA0105.namprd07.prod.outlook.com (2603:10b6:510:4::20)
 by SJ1PR12MB6124.namprd12.prod.outlook.com (2603:10b6:a03:459::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:53:44 +0000
Received: from PH4PEPF0000B60A.namprd21.prod.outlook.com
 (2603:10b6:510:4:cafe::5) by PH0PR07CA0105.outlook.office365.com
 (2603:10b6:510:4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60A.mail.protection.outlook.com (10.167.243.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:53:44 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:43 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:42 -0600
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
Subject: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in confidential guests
Date: Fri, 4 Dec 2026 04:53:41 -0600
Message-ID: <20261204105341.252273-1-pankaj.gupta@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60A:EE_|SJ1PR12MB6124:EE_
X-MS-Office365-Filtering-Correlation-Id: a6f1893d-2d82-4e17-8732-08df51f4ddb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|261026140227099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zKruR7gZrWd6Urxd1Io/k1YMxmjwhAbfZiDzmAYD0fwj+teUjqkcEzCgEPSER+B5RCNvdW5y/bL1/cjRn4ZXaZATOnjubVkaLJztf1qAvAMLRso2Ur71rYvnVC25l19nJyoja4Gj/96th3LmAvhVWogYlRgMDpZW1Q47dvhfjRm2EYkLH8RkPF9rXIaQ2VtdwP1uJj34P8WWkFr28NjiqnOC8ZNiZVkuimEb96ZqvT7ki7ZRj49wK9y+g46tDMsnK10zt6ITtG5mjwp2KceKdODlXHHI87Nf3BnQT8FzCI5/g+JmgmU/Bymzg4AyT/5TjqXp0v5TNmXonB8pG2EwADgvgPrhkqQoPdg+rly1+TZ0JDUUnHROk/Bmtv/QoYT1fgK8h9PEmWY77zkdymL7oWSh5vSKGSdqajx1Pb/Rp/jJhJKEUIHwCdVO8cTlyS8k5e1qA0n6Xd5qELa3HSIKdX7I+tyfv4K3wAq4yOdy6eRbrKvLzrGSDkgxEykQhrThl1qJye3piEsaoo/YOgM6/qHk8GCsF8TNaJSdY1La1ZWxBEKZhoMRcVLguzVTtIt8Mk8i7G84hKwaY5gRWcpemMuThVMpdRkWx66hs74dQODrM7jYzmUagzfwbykSKWCDXeLJ8iwB9tFNWNtPvhwTMg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261026140227099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p9ZcT1Ty8CgAugSjfwLEI7icjVtn9aNrxUHH8Smjw74gBYPm428dH6DERS9Sp95BBrGqiDRjDPCdFItfxTYeTtwqJ0MGjJVNiWmigyPoc5SMg2HNYVtN0S/KBARZErXNUJoXHAfE29Cqq9i9hSaw3N74xVSJbBqfUmXp5QUvMKsbuponjpHMWRiztkRaR5b57iQPcp8GfLjLxWdcplre+DG1H8+g2bIPEEQvbTO45drLJRizIpd1rE4BrvxHU9/jkxZLkPabqha8hujxu9pXFB/ZmVZkwrPjNsdl4p5qbA5qjiMTx0DjH+GhjAD+NCTbbRMxQoweLkHWGC5VMbbgeS/uuIFLXPE2W6xWniufwS4JWna/PG4l/reLDnw3EuXinKGFoaYu9es4x1wL2kzI8pe5is3HIpGzbqmk3EhGvCN6euwRELyGefkpte9Y+C5s
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:44.2051
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6f1893d-2d82-4e17-8732-08df51f4ddb1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6124

In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
memory bitmap before the command line is parsed. memmap= and mem= edit
the E820 table only afterwards, so the two no longer match.

accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
touch a memmap= hole, which is not mapped, and crashes the guest early
in boot. TDX accepts by physical address and does not fault.

Making the bitmap follow these options is not feasible in the current
design, as a unit cannot be half accepted. So document that these
options can and will break things.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
Suggested-by: Dave Hansen <dave.hansen@intel.com>
Suggested-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
    v3:
     - Say only that the options can and will break things (Dave).
     - Move the mem= note out of the x86 part (Mike).
     - Mention that the other memmap= variants are covered too (Mike).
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

