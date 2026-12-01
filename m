Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121247;
	b=EONkgls1FEHRmXgFKrU4Lcevulgntxx2UvUXC7XZz0AQvBsquKm/cQJ7UXrs6YygymAw
	 zqkbslp8QiTFD2YFHgFniE+gWxH928ltzLytmgziV/yGh4V/U5VGHy5QhG4n62d5UkGS1
	 a/xjvvbeeYtp12b5a2j9SFXRAsZLgNav0y2ydHrlKBu1Cp+HZTpSu5bC+llCqPhPsuzxK
	 hDW/ONbc/6DVncc0Q3/0gBIpNgawd3xWxu4rNwlQeKw3VkMJxZM47euc7yYSlczPnLbuk
	 c3myQ6nd0EL4pauLJB+Ze1yHas+9nSZxWXuNGErvD1chqjSI8taxkZALeFAhYMUX1RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121247;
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
	bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
	b=4Z/jiauREHw4OmlHAsGdyxyOTSEj3rBiPqd4Vpd0FmweJV5doXXiuMxyORTy+Lv6D7U3
	 SkN+7l3A7kiL43jIMw8gHoyfTec0xP5kqqZb1dlZlqsWaPWGqX7mD5Nb5FwjPToD7iSnL
	 IR1mZb6Q5y3jA7g4EhjrJufrgMEJN3f/y7I19S6qCR5Zeq3u+izJjb43qjppEUB3tXedq
	 nJ9fkEWiy7c+3KXolf+It7KNl76piqHDdTnDfesd4hcHnRS2kTHPc/tsrmc+advWSdQ16
	 OdVV64xBx1Vqqwe+CSHLEdqDgSgt4PrOKFNVujPRmDLgnGTs6cN6ZRDJXZixTdyKfkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V6cCtv79;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB476606A31A;
	Tue,  1 Dec 2026 10:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB476606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V6cCtv79
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvWhDvt147ZSUD3BDX+AvVZ7Y5QTrNg2JxRvh9xpPKC6Xd/mWMOqtj/zESnYPQk5i/CXFnYFYHQAWqfcASmOpzFYmujZXByCQgjZdU9Z+fB42SNOelaVQBBR4fGqbLZwYfUO8mzAit0CcetXwa0q3zgRYoRfrgvfWXC5lJyHghbnegTqDjwZLWsSpf66B4hx8R1FKbOcC/WJXemiO3pCL9GBWmLzw1/fMtMSga9LEobnucZMeNhBYZJTpWuKSe5uP9AUCJDI9wOCnlrsBZ/+0mwxsulIxeVFA27xsVFa+2S3HUnMoHR9rDqf5EudIz7fEoZGknOS84koG5ju5nqLfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
 b=uwb0YoPz/s6CIcOTtWu1l19GZAQIjN6FCKPyI42CmXGjlPoa8O/PUYBBLIqS/SSfOm0Webw7fjQBevq0XwsNLafLrEECma/CF3/G10OC5g2Etz/LSmQJGfHYWlxEPQvjHOgfc3WeqDn5XHIwtD3Jvzr6Z8mvxTtsjsdzhwMcHp6KOOb9GO6/DiwfxNKzHuawsx9SFtTcAg7n7NczhFgFk38nRoiawheKHe2M3t8tABTZ/HywEw23ow63WwYDwFC/hf73Evi7APChERlOJ6R912QgLVoxTa66qMlP2Kn9sfBk+VeTHCD0gDKjoTd8GDhgxt6hfLaip1uAi1yvEBN1wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
 b=V6cCtv79zJ0CdK4j8BfDJfAIkEPDry0bEM4v+oBTfIh9PLzmHSj8u3NqMj++32E1J3PY4nbDo7RNLFNEmlMkIbpkiXxi7afrCq5YbfI2TDxzeZs8CZYRczHkVOWwA2BgvQBXTDrEupobJ5cimxQi4UPQtOpdlNRd5IgSxgXTDHc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) by
 SJ2PR12MB9088.namprd12.prod.outlook.com (2603:10b6:a03:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 10:34:02 +0000
Received: from DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c]) by DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:34:02 +0000
Message-ID: <fc0be86d-78e8-4aef-8b20-dbbcbeef62ec@amd.com>
Date: Tue, 1 Dec 2026 11:33:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261125120301.223907-1-pankaj.gupta@amd.com>
 <aw6cebqic5fw57Uv@kernel.org>
 <57eebbdb-6ef2-4bc1-94af-20d36eca005e@app.fastmail.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <57eebbdb-6ef2-4bc1-94af-20d36eca005e@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0245.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::9) To DS0PR12MB7771.namprd12.prod.outlook.com
 (2603:10b6:8:138::6)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB7771:EE_|SJ2PR12MB9088:EE_
X-MS-Office365-Filtering-Correlation-Id: 8db82daf-8b73-470c-1966-08df4f969dce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261009223027099003|261026121527099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fu+s1Lkkd3Gsro/qe/tZoanMvPLHy90in2kQa66KDUG/jQeTL4ZiEjqqhF+zwzLourbfvN6kKjc7P9ZD/vO+rT0uqo5BeKJR+RhECQnKOt4roNzKidluGPS0K/YQDEDEddyi8elFYgPjUSygkHwEZ8WdyoFYlTIaYtkZUqwQVjvRTLzH2NF8aeiesw88uDTCY7kJVlBjTWHAiiUgEh75wEOnfrUd1m9H4w9p4pAKulIbZ2YuwzvbLkyuOV3JlEtJ0ZzE6F3L0ZP0W0sjP7a53fodpcwIRAnnjR/xw0K6+vPvuYgksTCdf079IpY0GiOtJrL5GnzznCdAPkqKqnTqSi/0IUqdVOjLTuPInR4ZhHucPrBeh90f1l/FJNiE2KAJHFrg72b3So7rubko3HsUTwugICxEc6kUCqChOvPEZ2OmYdodIgkShFSuLfspFgZw73opDjDMcRnuHC2jOyfiivArZFxpIxXgS9gLsguklH3s4UgMIuC3YHvyuxMz1dZ2MQ4As/OEXsIAxX0dJLWMd5c1vSlPWsLPKnqSbGzM0l7NaxHS0CrSoDNBWGR0R3HPOJEqSAj5P6aeUczvAgEWaqo1kJNtRd8tOKkRTqQnp5+sSo5ylN0VcBsN8I8IZqw8bjwcmLpYAkOh6qQlkzWwWq+VLTHkpskr8gQigS1E75o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB7771.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUVEWkdpVC9nV1UwcFkzSlVEQkQ0cXZENWlMazM1NHJQQUZpQTdHdnJOa1VP?=
 =?utf-8?B?eFk5R2tiWjRvUUdBazVjczMxbnhSU2t6d0pmK2ltVjVud0c0b3lySFdqT3Er?=
 =?utf-8?B?YzR6S2Fmb3E3amN3ZzB3NHlJbWtpUDFOOTBhK3R4amhVNXJRVzc0M0pudGQ3?=
 =?utf-8?B?ZDZOSDhscWFzc0V0NExhMEFHOS9wVzR1RGZiVUhKQm9VcVdnT0hyQWNkV1ZU?=
 =?utf-8?B?VjBuQ0k3OVNPWUVOSjBzS3NIbEZHWkllZG91SmxXVjJSRlRhZ3FZOXhlellN?=
 =?utf-8?B?TDVrUUErYm4xM1p4R1Zhays1MHE2WmtzdHJlbVU2ZnZzSmh5SXZVMWl1ZmdP?=
 =?utf-8?B?TFJmNU9vcGNYME1JaU9rTUp3OGdhMElFVGJnYzM3Mm1PUlBneFUzYTIrV0Fx?=
 =?utf-8?B?cUpRem9GZDNEZy8yMkx1SG03UExqeDlDaHp6V05UZmtxd1E0VHo1Qis4YUQz?=
 =?utf-8?B?aXdxeXZ6M3U4dEVnS3cxTjZFY3dwbE5SdFRIRmR0K0FZeWs1dytIdG9vWGxt?=
 =?utf-8?B?MmRMeEJpeFM5UC9Da2dGTTM4aUJ3WXhVZE1SQWQ5TWZjdkxUT3lYTGtlS0x1?=
 =?utf-8?B?TFVCUkxnTjFLTkduYjYyNkY1aE1ZZXFKeE1NalFaNGJhNHFjbVNJQXdQNkho?=
 =?utf-8?B?VmtIVTBtWkQ1c0d2TkFNa2lxQncwYjhCa0E5Y3JiOG1OekZhQ1M4czUzTE8w?=
 =?utf-8?B?TnhDcWhlRkc2NnpiT2JVTWVBelNUdmVRampDYmhZV1YwVW5oVEE1K3dQZjZ4?=
 =?utf-8?B?dzkyb05sTzBON3J2VlA0bXZoYk5IWFFDR2NMakdYNC9NWndlSW5waVlFVXhr?=
 =?utf-8?B?K1E5ejRBTkVwcVRaVnJaN0M1SWxzR29jNXBqWDV6VGtidDdDWi9zRE14anBT?=
 =?utf-8?B?MzV0bmgvS2hBK0VtelE5akJlK3JMRVVmL2lHSFRjSUZiMFVNTWdMNlY5aThF?=
 =?utf-8?B?UXNiSjVZdzRXeUtmM1NuMmNtSDZkMjF3NkpBd2dIVGF5U2RIbnlmeGh4UFFy?=
 =?utf-8?B?OVVwbE5hdnZ1aHRkbmgzVTU2QlFoN0N6c2liQzNYeFdYNWJhOTY0M3lYa1ZF?=
 =?utf-8?B?V0xpSUxLZEJ4cmZQYzlpRW01TGNHL1IxSlZaVkNBUHRGdDVzNmlFNWRzWXBX?=
 =?utf-8?B?bjdvaGh0KytJcmFIMkRiTHlXQ3VvRzg3MVhrM3pyTFFUKzZ4c3RGdlhheG91?=
 =?utf-8?B?YWU1SGtMRmVNRVVYSFFmcHFBWSt1NjBLYnB5T2d3NExqOVE4Z0xaS2tMSjlq?=
 =?utf-8?B?QSsrWFNJRis1Vk53UmxQZEJGUlUrYTZPWEsvZnRjQ3FqZ2xiWVB2OHlhMG51?=
 =?utf-8?B?b2J0aCsvaUw5Ui9hcmNoa1M0emZ0Vm5qOHloUDNXMnNDSjAwSzVBM0MvcDdW?=
 =?utf-8?B?WWVOUnNpNTUzL1BVaCs4ZDkvTHZWQ0lGL0JKZ1JmT0ViTlNkNytId3pvVVQ0?=
 =?utf-8?B?bU4zbDBpZVZXd3lDMDFoVTdnN2p2MkFJWGtFTFNONmh6aWUxZld5N3d1R3Q0?=
 =?utf-8?B?aXZaNzNQcTFnYzhrRnV6cmRqUUUzN3U0d3RVZXRoek9BeGZHbnIxMkxIeUh4?=
 =?utf-8?B?U0xIVTFLMVc5dHZSeUxkOUFVeEw5ZFNQby8zZGFZRDd5Rk1QY1NYaUh1dmdW?=
 =?utf-8?B?dWJuSUI2bFFSL0UwanNmaE9GQm5MQnRsaUpqUnRhLzJZRk9KRGFsZXlzRVF0?=
 =?utf-8?B?QWd3SGg1ZnpGSGloV2l5VnVseVFNSTVtMHlPNVdTSWtvYnlWSzY2NDBRUnJD?=
 =?utf-8?B?d1VianphT2tCdXE1eHEvakluem5UazRPaklQeWcvYnQxaGVUVHl2S2thbzd6?=
 =?utf-8?B?eFFPZGJFYUY2b2djZXpuelNDVXRWTzIwYkpIUlVkKzd2alpsenRIWDgxZjFD?=
 =?utf-8?B?c2t1eGMvMURIdlAyOUxWVmtTdDZmSFduaG05YXhvM2lWVnRPOWEvdjFTMG5F?=
 =?utf-8?B?NS9wa0xCSUFMOEpwSXpoQ2tueDRLTUpMTThUdnM2MmgvQkcrR2NxR3hyZHRC?=
 =?utf-8?B?WWc5OUJtK2srbGhpa0E0a3Zxd0g2cUhtRFB0NUk1em1SZmZMVllIOWwreUp5?=
 =?utf-8?B?THZ2NHdOcHAxL0RoUlo1Y1F3WENlenA4bitOQS91UUdtSGNFbDNkRS9GbDFN?=
 =?utf-8?B?VzIzc1pYaTBZYS9OTkE2NVpSMENNV0dxSERlNG93ejVXRWdlMjkvbVFkYlV0?=
 =?utf-8?B?Y1pueTVvWWh4NWkzYkN2dWQ4K1dOM0h2WW1kSitEYUtvWmNzWUlwODJvNGNX?=
 =?utf-8?B?cTM3WFdhbHBjSkd1WXRxK0M2M1o4Y3JCTVh0dU83L2FRck1OOUxzYUcrMk5v?=
 =?utf-8?Q?Wfbfwjnt8EvuUbKvif?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8db82daf-8b73-470c-1966-08df4f969dce
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB7771.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:34:02.2887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ErYraxlBqoWkSuKhv0MWUpZJsc6ZZra4XkIvf7EONgW3D/b0YhH4YdLbok3pza3g6BKf3WhbiEzWeb/p6YAyMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9088

>>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>>> index dce9b8f3ae98..d0e9a2c7dddb 100644
>>> --- a/Documentation/admin-guide/kernel-parameters.txt
>>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>>> @@ -3930,6 +3930,12 @@ Kernel parameters
>>>   			in above case 3, memory may need be hot added after boot
>>>   			if system memory of hypervisor is not sufficient.
>>>   
>>> +			[X86] Not supported in confidential guests (SEV-SNP,
>>> +			TDX) that use unaccepted memory. The unaccepted memory
>> Pardon my ignorance, are there confidential guests that don't use
>> unaccepted memory?

Will remove this part in v2.

Best regards,

Pankaj

