Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632480;
	b=l4LwudS8RxskJ0NtIU3ibpkHqe/5psNXrvORnZDqGno40ANVpdVQ6gZx+o4FYsAW8rZj
	 dYQokrxUsFSSuQZCwTrVPajn+TyknWta7wBWB+7ztZtGWBcMxCX6NUHgYDEiYKpifRjdm
	 c22nqbirtZfbOJVeilZ/1hFhsigDYJNi/SLZV18pg2rO5bJ1oe8kd1nFbOA/8AqcMgxTt
	 irXrfe1Cwlc5Bo4Df94Zvb3xNhlGlJzFkIEFOXCBzWIOINmSgYAKcVmKJYgzbVWPmu6uU
	 plpVRkSGrnvSR0kZYQ2j+nYdqyLcoD9iyve3YDBWoh2p4cJh/7S+ISCKaKrvAUmVPjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632480;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
	b=31l0MTRVPpPG5cEnU2WJuKprmvNGDU27aoRzSLKzlJ9f4aFgpx+oEQi6AlizFAfklicX
	 Tky9Hh0B/9epGAG29FVBuoKZtBEq6WQXAYHtkN264tBlogG0CXO4TQAvDZ2jQktuytH21
	 /N/RRK1FlrpY1QoBimCa90U/fvE8KRMvVG1XTzQJxsrLjrdPLPdrac4q12Dvd5O7BTP2q
	 /RrgXCjEIMYDNq4IjgcHpS+dghiLspqzF6rpJ+IicG0ck9li3HwD+Fu7yggn+xNGqhddK
	 8QY2qFiaZ/zM7GQ75rGP3maKO4h2jQguPp5Me3pSBOECixNHUsRf6ht/ukYhEKxu5bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pz1rOcVX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012013.outbound.protection.outlook.com [40.107.209.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353BD606A31F
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 08:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pz1rOcVX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DpBkgHyHgFTZRoqfrACsObQOnAaZQszb7nNtgU+y05N5p8ELy8mFZWuR9Hpbl34DAmO/YPeyMBCU6e9K2BM5rA9emeWKGdlYSWvclG1wDRAsEV7bJJyo6Zb7vuJMQkdvFS/POvTDml/vkZTgEgQdvrM1Lz0x/PRGk3lQfuehkbllrtlWVXt23O2BccJHUdha8fkgJIkLmu06ADxjjyveHHDLZA6ZTk8qeNKE/qT0nZ0XDVSfOnHiB052XXcaSucyimLV39MSzixo0gKhuI8GrigjZCqxQE1JdXnC01g6576JL5iedDdTxjZZ8A9WceIfc4+x4Yza6m8GRcmGXw8Yjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
 b=H93rtpJx9uCOsyD7q2eLKfj+7ulZ0MBMpELj8TksHmX5w7uosj7J+tCbz+5Q4MJioJb/t5V3In8g9sfGi/lyzDs3i+eeR5Ozh3HavEhKxHIyOaHYHDTLEubU5sh208MvO51jvASI2zSzfJW4YPBIxcXq95uf1PKpSFE80CvbsEI+y3UQQhnlWb51/ZeSu0KoQaUuYFWNTCpu1+wPyoPvBLGO7oBAmVe7C3wMQcCOp8np99u/dOCcBwsawu9TutOZakPrcHYJuFKoFaWSEkYqMozfHtuiXwTKKWysJGhwgA+IT5yF8EA4cWJIbIPQgdmpgTO95JL3r/9lg06hafk+aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
 b=pz1rOcVXdqa57iq28ue1uzpXPH23OOuAfsLbhpcNGeA7vZhfqd/AEEFesgdREzfaGXDl1991HVH1zs2pwNPAG8BL9jPBw5S/8XXMOFSuvvGfock+e0wy02e0wJ24h8z6IVpUf+Xz+lgm2bvlct5DF1YzChOer1zH0zO3Yt3SbyY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by CH2PR12MB4086.namprd12.prod.outlook.com
 (2603:10b6:610:7c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:34:36 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:34:36 +0000
Message-ID: <1451c0b1-d58e-4a3b-bd2e-4ef2f3b243b8@amd.com>
Date: Mon, 7 Dec 2026 09:34:30 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: sashiko-reviews@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 rdunlap@infradead.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org,
 linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Dave Hansen <dave.hansen@intel.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
 <sashiko-outbox-251420@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <sashiko-outbox-251420@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0310.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::15) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|CH2PR12MB4086:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cfc45ea-b688-49b6-0568-08df543cecd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003|261009223027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fkThmw0NjrC0zPOcLTtUG0BJexOFXpxqZ4bn6zwLDvucpwm+R5FPhkz5De1sJudSUgJe99CO0buHvhR2/j+GthizDKvRgs5G+i5Pfr4Yt+K38rWYgIfI0GN+GhGtj+dyxFljYLs6p3G87Hwv5BRxYw0J0PpA+04CY2s07e2rbmzT7K4C5ClfOAK93OFv//18AQm86S4ODex5PXH3dcYwuXbqWBclfz3cePheZD4Hfjsysr+m4rQRlexC1l5DnjWrVv0iRP9WtwIb098xNKUk3WHKhD60N7Wffb9TMGlBdoc87drogqOJHjAbc3I61TTHNhK/NBDWcnc/1LRPLEZYSihv9S8p+wMGS3mCdbdEPhPVNCEb+EzIhg6dqNPJBuebYNew+oeRwQs0rUUvZzsuFkgCJxvccG8Ht7I+4doK0+lwgCYhZhYuKe4CVDkg0nTAtfRUPWPue6sHKsQ8hI4t4wsNdh3FwhznvOtPISNpYemmWVwnoI6s4dwEADa+Ei3gr3AoK32lgflfgJcp3r3WaNQMvQvbHfI0CxSVQSiqMxI7EAv8Gv2ZQ6fCWKlnMYkFLNpDnJ0X8/NLxuK4Aceidg3SEGuvv/BPfGDFO5jmicTF0AbHrxEvEyGVEFtws1LN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cE1KQmQwUC9KbFEyZTBZNEFrSEZPTVZOYzBwOXFUajB4dk9maU5CcWFiYzdo?=
 =?utf-8?B?MjQvZU12Q2Y0UEJZVWFHUitYb1FKdUVKZHhGVVpKZGlmOEdWak8vRHhRT1g1?=
 =?utf-8?B?Q2tRRUhta0tReHYyeU4xcWZvVWRYdzA5enE1cm1VQ2JkRzEvMFdWc2ZEZWli?=
 =?utf-8?B?NmF4R1RpZHVwV0ZCbnpiNkdaUkZQUzVZUVZGVHkwcHlUYnAyaWZGWXBhOVhR?=
 =?utf-8?B?RTA2ZmltZWtYQ0JpWmtaKzkwdm85NnJ3ekptRFgwQXZJNWpnN2daK3lYbGk3?=
 =?utf-8?B?Q3hRdldDWUo2dThMbGprTzhySEdVUU44Q2x2bHF3KzZ6T3RXeGc2YVNKVUQ2?=
 =?utf-8?B?OEZmazdpdVRoM3ovTjFmTjhWL2hYLzlLZVhyUnloTUhhMDNQejRXT2xmc0o2?=
 =?utf-8?B?QytMNUxWNDFtampNTmlFWUN2R3cwUEVSdGEvaVBqNi9kRTUrS1RwWGNNSEpx?=
 =?utf-8?B?YmpGZGtsdTJIUXhFYVk1cFYrcGtGZ0NKSVJkNGhzSTNxQTIyUUJzbU1OSGxP?=
 =?utf-8?B?Lys4M2lVZzJTUjlGS3IrK1VTUXdBTkhHN1Y5ekpVU0hZb2tFKzdmZW11WmVr?=
 =?utf-8?B?WE1vOHhkcm1pNVAvOXZYSEZOVVpEc0MrYXhXVXU1aFJaWkNWTzFzbjAvMWl3?=
 =?utf-8?B?V0tOZkREMCttV0VucGdVU0hyTHkwZVN4QlZtWjUrTy9qKy8xemI4S0VBbmxw?=
 =?utf-8?B?aXZsMkFXSlBQcnZPT2dFSXphTzM1NkZwUEx5WXVDem9DTkZOUlRJaHpCd0FP?=
 =?utf-8?B?NUFQOStTSGdsdmo3UGZlQk9KZWtlRlJjYWxqQTdCSnZXNzNXUHZDblg3K3BT?=
 =?utf-8?B?ckhhRVBRYlJOMkhlakRjL1F5VlF1SXZFNHQyUUNBbDI2VjZGQW9Fa0d3Kzd2?=
 =?utf-8?B?MWhOTTN1Tk1vWDRkZmRnMlF4NFpmaU10SVlZWWdwWnpWNGg5TWpkZmFxNnNr?=
 =?utf-8?B?YjBsZmJrK25KdUg4NzQxZkd6Mm1RK2xqcldzaDVQT0RFaXJ0NHFURDB5SEdL?=
 =?utf-8?B?bHNoOUpmdGpmVG41cWNFTWttNis1b1hySythdXNNL0hoLzlMUlRNZjFCaXVx?=
 =?utf-8?B?NFpObVZpcWN0TGZTdXdtdEk0ZVZudlZIR0VYOWE2NyttVnlTN0l5aUgzVjdz?=
 =?utf-8?B?UHk4MnBoOXZFaEQzcDljYmVoaG9OdXNBeVBNYXRoUVg1NHh0TnV0WFRCWkR0?=
 =?utf-8?B?ZUNHejNoMlZYeVExeVNhNk1Qb25oT1dpZjkvemd4c3U1UVNsVENWc2kwMVg4?=
 =?utf-8?B?VExhVkJ6bGg3Sm5LVEM0ZUlVVmdwZDJDZXpLZEZFUTFwcit3T243eU1sOEt2?=
 =?utf-8?B?NTdzR1l6ZUFhTXJ6WVMrOTdGbUIwSXdUT2ZDRWdRQ2ZwZCtZZXF5b2lUSXEr?=
 =?utf-8?B?UmtRSWRqMjBUeTF4eGtMK1Njd1llT1pYVWhFeFRPRmpJNDQ4eGdvdkptc0Vj?=
 =?utf-8?B?anZsaFl3dkNQek9zZjQyZjlIN01vdlViS2czR2lNRCtRQk1kcUk5anFKQktk?=
 =?utf-8?B?MVF3alZOSGJCQ3ZsdXByMG1odjhwdEs1UUZaaTVSd3dBdFhJZUhtYjJSNk5L?=
 =?utf-8?B?akxuSWFaZWJPNDVBeDBWL0JKQVB5b01FQ0twY1p5dXFhc05POFpEeGR4SEZr?=
 =?utf-8?B?OElMUWY2YzdwMDdjZnFpOHNCdWRvVGtQUFRXWGRiZHJ1cWlHR3NwckVIcjZB?=
 =?utf-8?B?M3IxWUVSMm1EcExPWmo0dmdDNm55U0ZuYlFZRmxHZlZpVjV3a2thbGx0dWJu?=
 =?utf-8?B?bzI0QzlROWtmeDd4YkhYbXdMd25pNmFsRDBLMU56enJ3MDVUVyt1MmxYbmFn?=
 =?utf-8?B?Nm1hZGRTU0FQd0FaRG5jN0pOdElLazhKZnplelBNTnJXdkZyY2R6OUlxT2pD?=
 =?utf-8?B?NFIyOGpUUERHalRuTVFyU0dpbzc0aTRmZHlITlFNaWIwazRkU3B4blNWN2NI?=
 =?utf-8?B?N3AvZWQ5VWxuZ0VpRHlFci82S0g4dlJ5eGlYYXRhN1MzbjhOc0FWaldoZ1Jj?=
 =?utf-8?B?MlF3VUJnbnExRTRvS282Z0IzbS9UdmlqMThXMldydjZwaDYzWUdLM1ovbjRO?=
 =?utf-8?B?bkFNK2sxd29aL3BhVm5xRFB1dmhWd0R6b1poa3hpemRDa29uVEtkQXRsa1Nm?=
 =?utf-8?B?d0dCclZhRUgxSGVtY1k0NWJiVllBek1jN0kzMTZETDNYUElHZS84MVJwZWEr?=
 =?utf-8?B?M2F3aTJOcUpKQ3lGNmtKQ2IyRkJtd3lUd1puTmFHOXRwaTNYVUpWUlorMi9K?=
 =?utf-8?B?YUFaczQxczJPbHRDZk5qbVg1VU13UXpmdGNmdVE1Y3BaWUFYdU11Q2hiTGxt?=
 =?utf-8?Q?noJa4vHnJN+UKygK7g?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cfc45ea-b688-49b6-0568-08df543cecd2
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:34:35.9552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 51owa49HOKwuyBSu3jPAY7bSOeAb0d8N+4Vu+luV0oa7XXcUjsYMnKky0WiAPALclb+JOiGgKhMRkMnCipBRpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4086

> Documentation: kernel-parameters: memmap= and mem= in confidential guests
>
> This commit adds warnings to the mem= and memmap= entries in
> Documentation/admin-guide/kernel-parameters.txt stating that these options
> can and will break things.
>
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
>
>> Documentation: kernel-parameters: memmap= and mem= in confidential guests
> [Severity: Low]
> Should the subject line be updated to match the generalized warnings in
> the diff?

The commit log provides more details about the probable issue, so added 
hint in the subject.

Alternatively, the commit subject can be fixed up while applying:

"Documentation: kernel-parameters: mem= and memmap= can break things"

Thanks,

Pankaj



