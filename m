Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382497;
	b=hEJs9BDFFdwuDisHWCgsOIUxFQIRHJLWD/ySDIu3cUV11B4RwAFoSvuAupGpyFHhoL8b
	 4iO378vnSptFCktNIkt6pk2UIgsFWQLL6MMOV7DOm+1PIXi+2bxQHkDykQqSzO8w7vn60
	 ZDFsAbOUH6uY3whtxoMNPH9lpA0BNbtc36qDrjKMpfMfkbNjqlF5mt0E4Ah23bes/tZGa
	 k99d3rDGN8FONL4ezDUINjjwiZ7lbXF6KSHheW7B00GGvKXrHyikDHd3WYx6kaVu4ZbI3
	 /OGVL6Xu30kqRyMvfVXODLfeTaVFYYiPTGxjmUlU6QwBDqgFQ/9wryyWlA9vIc5eoFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382497;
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
	bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
	b=dYmvXsc7Qz4B/4gLd4TIh+Vpjm0/8FQy5/XkCXQGpJcC4YcQWXCqCED11hL48e2bhsT6
	 PHWfhHwnFLzRO8pReNzBiRXHYLtKvLWN089PmZNJqMqmZWmMCKVcKRAnier/qawfmkBu9
	 4hECnn39T0YT8ejoZ0ljiFB2khuluvJeqBQJiE2RRvaAp7u12cWv3CdNN1ipqh6Xi9VhO
	 PDd++vYCwXTIJtr6jnVK3tAGwdivldan0z9GtZgNUuWgLyzP3ao0LTFpH6F4/tB5YMJgh
	 XYBD4a5ACRw6+czzpjC8FGnevLxMlInkXWGfLJSGKk+uK44J/xFuNuSt8dVDWVzzYxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iwkiO3vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012020.outbound.protection.outlook.com [40.107.209.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CDC606A33A;
	Fri,  4 Dec 2026 11:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CDC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iwkiO3vo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tKyAD+Po4CDQZa5ykPTKkXdeqbgwzwbDaEW4mJEpC752LBlohxR7ow7ewQhNlajs/iu/cNPu03xwjXdaJC6GIrS++fyfpqERB5q20DR2RR90ip/SBrbKxb6bsuydmVjCwZFrOVYHoJI2Q/S6aSj9RZ4Wp5v/ohrIpHuFt5HRrXlyBkynY4Kf4ojSN8GY8QQhI4Bx53zlsPFZsp6DxyaVEDT6QalfHGizo/ilwlmCFI5tFM7k92vu7G0XHCcUM4NTl73GuH95aGjrAAB3HM0KX7L8KA3diInGsfGncJ1aIkAc5XERiZyplSS2jkrd2upcnZCfAZ3/PYb34JKR0GIqgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
 b=A+mgat2+cNzuMKHdJvar1cMiVGIgRCERctzfJCf0JuSlXgNARFd4W8ZA6R5WnnKjJb4xtQGUOiKCl0gu6j0s1VsK7ZTJCm6r2BVts+NRzzy6aJoaWfMu6GH/0oj+7uDaaUnYbYdN79RJIQ+94C2pm8lVnRh/NjMCl0gJgfkowur07GqfMcrvZg8wbIUDdKv7sc6r+jLJShN5pPPTX1Hwc+RagFmLKgXMupITRAfvfDoCBaVonjbY9dKuuNAclkqUSkIjnT8LDLqdNhGG95EkCwAU8FynzmfonTVf6l1SI+HmjcPSKSF7ZNngTgkBuZ7HDsXhX6oAwBRaip6gMqWyoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
 b=iwkiO3vo+nZQ40VLZ37XGrsp07fd+eBq6SGvdeKc8Ct8cS/36ZUlmMsY2l63iNQ3iT1f6fX52huMav+bT+MgQefUcItouiZk4YektbnRyQOL4sxdwm9zZtI/Y2Z5aB9x2mbhERqJWXK2bFS4AE0upSBEu9jGFmQSYBneAGTc+Gw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by SJ0PR12MB8165.namprd12.prod.outlook.com
 (2603:10b6:a03:4e4::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:08:13 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:08:11 +0000
Message-ID: <f4497352-9cfc-4f0e-9be1-0b7cfa8e3082@amd.com>
Date: Fri, 4 Dec 2026 12:08:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Marco Elver <elver@google.com>,
 "H . Peter Anvin" <hpa@zytor.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <axFxTGjnrzmpWVLx@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axFxTGjnrzmpWVLx@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0406.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::11) To IA3SPR01MB72172.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|SJ0PR12MB8165:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bea7c0b-5804-4ed1-2813-08df51f6e248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	laRRCSYH4lf3MNMdcwXZ01Ocm0FI6GzwbhupIhLdol1qMTR9cBirscTkIW/K6YbSOnerwrm8oBhy2cqlaR84U5GOgPt+h59tDMrCCWQWI5VudyTzNIClTiLYw7xG11Vvk3XJ27izFzSjhDkQoVbXa7oakqGxbJVAWDsoCNeZ2uMnwVzgAF3drtpyuu1YoOR16E2Gjlt4IJTAkrWU8xK2OmCSf30wOAxEnZmiHnf7+v0D8dYs40rFumsa6cRuIPbApofXMujJFPquDBXaLuGre13wz3Dt2FhVll9cvBYzPsPasUM/9MNxEvbmmEXbiEwbu4bvbCzmiA6XpsHYCnvQpqMDbeAXj41I9CupAaQz0xFv2mmEreC6tvtrrLMuytplaHyqIk/J/y00a9yTdik/2bC/ZyKI8N5RT/bMM9ovkIJhR8SX9vdqo28Evs+LdXxSQhCPwqR/d+x4egHumFb+Y+f05ZDfljMgQaxvT/iA6k/TxTNmf2aICjMnDK6aZsTnRUGAyn0omI/Sp07/mUU2MyFr6wvHgei9FdVsO9hvxvIOnffvUVvWwMRnZ6Zh5nKWDKF6h0OKC1KTup0k4H7QUcBtP5H+HNgYvF4Zk2bCOOc/sT99QlOmGYQSZXQIOPCN4BuuIvofeZNGpeLOkFf3881YDmjG8/99ZNuLmYKrR14=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1J3NmlmZDNSK0ZwQWk1OXBFT3JzK3hQQUt1cHNES3c0d0lRTmhLM3R6M0NC?=
 =?utf-8?B?a1hqWjlNbmhhenk1YVNEeGNsOXcveFBOdnhlRzl2dE5ocXlqR2M4SllTRE83?=
 =?utf-8?B?NFNWaE5NdjUzSWxtQXlaN0JHUG5MMFFBR2FpOGhvU1ErbnVDR3pzWFFHTzZF?=
 =?utf-8?B?QzZvY0tmZUdyelh5UFJwc2Ywb29hbVZVdEhTWjdzSldOSFV4ZTRIOVNxdnhj?=
 =?utf-8?B?Q3JRNUg2VVh1OHhOUHg4MVJoVjZWWHRFUkNhMWplN1l3SVBJYm9LQXBwQ0ky?=
 =?utf-8?B?UXhJWHV6NzFIWHY0R1dSUnN4RmhPSjhCcUcraXNCWW9LUGhiYnlDbFA3ak9s?=
 =?utf-8?B?OU5RaVZlRHhPNmZZWkN5N2lObnNobkcydlVjR2M5dW1IUXlnYzllWFRqTFov?=
 =?utf-8?B?MFRweEYrbUJYQk5XMi9CRC96VjljeWJGT1lmS0NkMVEwenZZYTVnRGFKMW9u?=
 =?utf-8?B?dWc0WUFMeUg3L2I4QlJVRmUvcE1ZVU5BeVZZeFJQdmVud1lxeUd3TXBodnBt?=
 =?utf-8?B?K2Y5NDU3YWZ5T2hBNUNWL1JDaWJXMFBjTFk5dXRsYUNWU2tHVGdsTWNHVmJy?=
 =?utf-8?B?QTliUWV6bVBnYkJHNG9oQTVLdGdsYUdlUDdVVnVqNkN1VzZ0WVNNUVVDOHhU?=
 =?utf-8?B?cU1MMlRpMTJaUUt0WStqMy9JeHUyd3JnN3o3Zkt3SUExazM4VWhCdjJJcnVZ?=
 =?utf-8?B?Y0pUMTZKTlFzdERzTDZkaDFURUdPTE4wWkdaQ3NzaisrdWgrVy9Kb2RwOEdm?=
 =?utf-8?B?SGxJT0RvdTF6MmdHYThrLzJxc0c4am55KzFNQmRleEJhWWpRMCtVMHJGcWI4?=
 =?utf-8?B?MS93TzRHWC9oMURzc2RnOWRtdHJPNEtSSjBENFZjNTUyVnZjTTYwYzU3eENh?=
 =?utf-8?B?VG9SY25qdVFaK3ArWFh4N2xVenBxOGtLdE1iSlNEWVhhblFRZXZycGYvWEZP?=
 =?utf-8?B?ZEVzc1p2NDVibFJ6TGVVaTBEa1dPTGpSSThUMzNpbXZZQXdmbjJXWm9DcVkr?=
 =?utf-8?B?aHIrNHM1aVZabU0xWDRBSW15MFZNRTdhanhjK1h2RkNYQ1NVUEJLM1JFSXVi?=
 =?utf-8?B?dnk1L1FEekJ5RmNoWm9LOU5iSmovWiswYVdpTGhKQTVIeElzaUlPWWVhUkJN?=
 =?utf-8?B?ZWE4b1VJa2hESGVYeFFqbkVTR3VLR1JEOG84Y1JtcTR0TVIwak9nZlhHUjFJ?=
 =?utf-8?B?M0hZRVM2YUdibXJ0WVRCMEZnQTNmbUJCWVVlcUlySG14SGlIOERuVWhtL3dv?=
 =?utf-8?B?S0l5ajdoeXdRbUNlV2JXZ296eEhtZmRXQjhSMkNFejlKQUo1MHYwTlB2dW1L?=
 =?utf-8?B?RDY4RVNrVHpySEp2NllXbnlZbU80RFF4WUFWOVowVjFiWnNPNzFrK2wzQ1Fk?=
 =?utf-8?B?SFNHVUpTSVhFMUhiNkQ0dnBhSWQwZE9RbEJUeVN1SDNYUnl4SXVvbkZtTzBz?=
 =?utf-8?B?UVhrLzAySjZUN3UxZktTOWtRRmRFSlUrR1FnMGJzMDRQbTBSNXE3L1lmbzRp?=
 =?utf-8?B?UVk0dWRDaXB4Q2V5V29LMmgvYTJ6OS9HMTBla2xLNjlDc21RRFRLWlFXNG1h?=
 =?utf-8?B?NUtyR1lXUDNxam9XTUNvSlZsTTNKVWpjdElyL0NaUXFGWXBOanJVUjlTU3J2?=
 =?utf-8?B?UWR2dzBSTkFRaFRyd2tvbnlKWUwwNFhMNXVGQlYvV012QytkbCtxNWNZNjJx?=
 =?utf-8?B?U2l3NE9MRlZkMFFmVnkxMmxsYjh0d0ZuQ0ZjZ0Qxak92dEc1VWNGQjRYS1M5?=
 =?utf-8?B?M1drdjJiV3NaNXphS0RwTXVwMWRJMEttVXhHR212dzdpTFZwUVpLZmJlWkd0?=
 =?utf-8?B?WGhISWMwK1hxY3FvUVNaVDRIa2Fqb2RmWFZ3RjRYUnZ3VE5RU2ZERXBrbmtn?=
 =?utf-8?B?N01TMkhQcVFjK1FDSjcwY0h1em1CWm1MNlNjdERpcEw5QWNPMThON2dMdkpN?=
 =?utf-8?B?MXVMOEZ0UnJGU2h4V2lFbTlVdWV4L0h0L1BJK0t3ZzlGNytycjV4NFpkQndj?=
 =?utf-8?B?WHNsSVBUVUluMjZCUC9jQTVuVFI3dlIybTJlam1Jc05pSEYwem9IUmI0SVk4?=
 =?utf-8?B?bjc4V090NGJ5bVZJT3dSMUh3MzJvK0daekFvUmgxVlJ6RjI2aUxBbVBQT0JF?=
 =?utf-8?B?aUgzaTRvNTh2NVlNdnRFM3hnM2pJekxGSUFSd1lsV1FBeXpneTJBZk1FVjdm?=
 =?utf-8?B?WkhCQ2wxT2xVMUk2UC9rdmFEaGk1NG5MeTFUWDB0amNHdGRod0ZqbmllakI0?=
 =?utf-8?B?MGlnRDg2Q1VWdmtnZmQ4UTJqUTNwZitLd0JQaEo4eEFqQmovWEZLdjFxUjYr?=
 =?utf-8?Q?dAXxYRzuKI2qBC6QVN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bea7c0b-5804-4ed1-2813-08df51f6e248
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:08:11.0993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sc3MgMjVAlCboXCuSv2s/YeAQ9VtGIwZZ+zTLXsER5QbksS3fZInh+lBy6fmSepxw+bS53nB989MekIE10h6uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8165

>>
>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>> index dce9b8f3ae98..9636e662fed1 100644
>> --- a/Documentation/admin-guide/kernel-parameters.txt
>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>> @@ -3930,6 +3930,10 @@ Kernel parameters
>>   			in above case 3, memory may need be hot added after boot
>>   			if system memory of hypervisor is not sufficient.
>>   
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>> +
> I'd move it out of x86 part to [KNL,BOOT,EARLY].
>
>>   	mem=nn[KMG]@ss[KMG]
>>   			[ARM,MIPS,EARLY] - override the memory layout
>>   			reported by firmware.
>> @@ -3971,6 +3975,10 @@ Kernel parameters
>>   			Example:
>>   				memmap=100M@2G,100M#3G,1G!1024G
>>   
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>> +
> And here I'd mention that other memmap= variants are treated the same.

Addressed both suggestions in v3.

Thanks,

Pankaj

