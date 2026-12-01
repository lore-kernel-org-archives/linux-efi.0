Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121126;
	b=moJZuhyEheUnIdl6NshVDbv8G2IQGHJefmoeq9nI0jKQ0hWafG3N2aygIn/dbMHwt+SU
	 OqqlqqreXO8rtuqbWVaj8zS2vA8unE4bH8SvlKMQxxnSZQfMDQLxKuh4Z+Fdp2Q0yz3CI
	 kTwxt/bCI3IkHv92EJd/EQsjK+AByq1LRyI3/ZXtNVkBXXC3It2irDgUeFIqC5DcFOHLG
	 M0MVSUFnlXU0vY2427w6JbmhHmJT/41E/V2EKUpj9lGC4hM0evowXJTexIOmo4XAS9yDY
	 VbVU0QcVvZpPA6WiFugtMwDkdhDEWvCBGprwnfd7HZYVwDN54+fJwy7OPD3vfd6QcDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121126;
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
	bh=E3MhjaGlMeC2ZQdeZPVHstdP/2tKD5GqKucp4dFXYBg=;
	b=G65DDTPUqKQpBZ2SR6xlQav3IoCy1vdcVNgrCk5f3WT6v2G7mg7kjRpVW7mYpKq9hA6a
	 0MWnZvLqpXdQuTkjHmaKoD+CQ8p16brxpsORZSfTZsuNcczwmueXa3kDxkC5tlZfNsMRP
	 MUG/iUBJDIzBhRULHGFhGKVyu8m1wocSYcUntV/Xseww6YfGEBpfc4Ai+R03oDZF9gv+8
	 tEYP0tqEQ1Wt+cDL02fk8LfeHkUGS1AbBMBgUYEA9WJFj7zB+2oxgkC9ZzrEeF0+6ad4g
	 qgr7LxzBw1H2ZvZskD852vn8Pra6i++WUSodflPqtTVHv7Vc8skGDjKeXSVWqSNbgQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AZrysUPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.43
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011043.outbound.protection.outlook.com [52.101.52.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CFF606A31A;
	Tue,  1 Dec 2026 10:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7CFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AZrysUPt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W23+rReFgnQVq51eFf0R5BOCdDkrXiA5IOOy5I3jl5OrEW5BEU2cpCco3xqM9UX0XBWxscCEwUol0aaKWz5ykr/F7+4SccGer3cpjBg4zp0AFNvk/lwYUe0HolPYIWD5QUPkOW8Sm2toJJgR6D9dy8Z2D9Zr9Vr4b5RM9Pdf+fR37ABY26AqLVZyMf2BKf9j971eR8Mlrq93k3uMfiMftiM40cXXIfG7nqfW0WbR9FRLeOJG0LZARWIWiYVxe0yJLYTKtwA9mggINGngIE76jVSdQCyM7xk/I8eNZ34HMqVBVQ5Gybjivwp/KWRBGPmyc7U1aKcgl4MwoynUTKJZaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3MhjaGlMeC2ZQdeZPVHstdP/2tKD5GqKucp4dFXYBg=;
 b=o8yIZ10CrwfW4mtI2RkkfSH8IIOeyKCZIKXKdTq0Ny+dp5Gil5QDlCKgIs52o553mN2yonOqKooS7lJr6SM15xz+9HEtnvtgrlyq8Ou8OACzvdRrM5+LQuHXU1BPSyNEFvG6aJEU6lOSvm/5ZMNdWAGBjED/O9BbROjWQiByEA7QNdF+5gWRT9PEQ956yyTM2UM9nERRlDY+Qo2SI5RRQ/bueMlp/AFnQeGQ1YNZ82uMpp/qDxe1EPxC4zkDLf7wafdXo0mvjOrPbjefWGbede5nZzX1q6g+DA/9GX1k2vG7tS1Oeey5Pey1XR0EXG5eewNVvpLEFokk4NLmI+Ksag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3MhjaGlMeC2ZQdeZPVHstdP/2tKD5GqKucp4dFXYBg=;
 b=AZrysUPtm8oC22Ahu7uBklbvA2C8qc/7Bh+2oGAbBx8ykkcacBZ7OS2JhK/bUzSujdrIYu/AbJtF/PDSn3OuMH3aoZijDlEDDj8GMnOcz6gnqr1d83N1jcOF1jGURV8N8U+9lQT2FP0PyaJhvYaww0B5We2rkGp6c/o0jAKY7B8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) by
 SJ2PR12MB9088.namprd12.prod.outlook.com (2603:10b6:a03:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 10:32:00 +0000
Received: from DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c]) by DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:32:00 +0000
Message-ID: <08a736a9-dde4-4aad-a770-c48b368cb79a@amd.com>
Date: Tue, 1 Dec 2026 11:31:54 +0100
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
X-ClientProxiedBy: FR4P281CA0242.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::20) To DS0PR12MB7771.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d45f9603-4381-4ef0-2f25-08df4f965538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	ECxC9mke58wMVwhTCOVrFEY1R/huRjZ68i4p3H+bIlPxGgPok2O4ol4LjKqXhU/HTMtW9E9Fz3ESKtavXam6mCujOv0Uv/2AFTqiINLhLh7M5fDEVG1udMsyq4XA+EolnpabJt+qMq/f1vHjiiCgpS6C7d57rckTrm4F3gT8e+Pk2zXQ2+F8T0fDqAT1bJNCkw7oJqlkgKge8aHiwCu+BQZMMaTN1ww1SuYWEDI00hm2Jhi2nmtFIcMjWqpuiGN2zPXSI1C3CqekyRbZTBoUl6cZ0PJet0qwLGcwfwn4yEx1OEMSpk/drbdwGIC3BsfGHoUC/qI+vkw8FDeOMSU05F7REYvuC0xBi/sdeFuZHgoxBo8LhNDUvy8NTWmCmmtSe5Eeg7XvIGvg1ZneTpQNCgJt6KhFYcyeK6eL7W0zqOfiSYldyROQZszKJVhY35771AQwsHsCfCq2AW1Poct6d7O/r4J/SaTiekjA9APWix3nZITMnylCCxOqnG0KpRsQZvW0oWbC9lbDqCSdEY4JweU4efgIxpkqGYhb9qwsyLS/HSj47C53qiNv8XIGSMxBymbgm/kFNPJGkrhmj1yW14pgmBWnL3o9CpLMzkN/npsKj8j/H+WjiOAmG9DP7UCcUJ/Jvx6joPaueAWWdw0et9v3MaFtWjCROuCRpOS3Wq0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB7771.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGV1WVphOHUrTHlNa3hUR2lsdVpYZ0xMMTQzWlhReFBOdit1MTVSS25Kdkd2?=
 =?utf-8?B?NklqclJiVmg0eERzaGJuUjI4THRWUS8wMSs2QUVheTl5azBGZnExL3JmV3Jq?=
 =?utf-8?B?M3ljMGo4THV0Z0hTVWorM21QK05xREg4N0kyaTVkN2RyeXc0aHNPMkZ0NUVB?=
 =?utf-8?B?R2ZJK1p0amNaTm5JeEJBTkFXalMvRmtjQXF6bEQxWjc0Zy9YUWE4aG94R2U0?=
 =?utf-8?B?a3pLWWNSNEpob2xYWlVpa2hQQkNFN05ReGIyOE83bklvTkhGY3VzV3pKc1pG?=
 =?utf-8?B?OHRQazlpWVlQandMK3lZNlkrTU43aHJDMEpiNG1WNnl5RjNxU0lLUXE0Mmc2?=
 =?utf-8?B?NmlPWnROOUV3d09pSTRJNTBJTXdtc0tycWx3d1lnSWpzTm05Q0lLL2xzYThR?=
 =?utf-8?B?SmtxUTVuZHh0L1o3a0IyeUhJRlYvVzc5MTVXN2ZrNGJHVHlpNk1WL2VuMDJZ?=
 =?utf-8?B?N0Z6aEdSblNRaUV5bGMrblBxbW1FSWUySmdTZEJHaEg2VncrT2tUOXJScHc5?=
 =?utf-8?B?UjRCTGRkelZZMk9vT3NuRTQvdFFMbm5BK2ZkWFQ0TmE2cXdKVnprU1lzRTgr?=
 =?utf-8?B?UWhhZ0JhV003dGxjcVc0cmtvdXVtS2p4bzI4N3d6QkM4QWh0NDRqUE9ORjNq?=
 =?utf-8?B?TnBVaG1YOWhNa2ZjYWxjSVFFL0ZUNzQwZHNPM1NORCtxSHlNQ3IxQTVIcnVI?=
 =?utf-8?B?bnkzNWxIRkhvNVlsM0JwVlZVUml5eXVJRmlveGNJYlBjTDZVTFQ2UDRDRVov?=
 =?utf-8?B?RTNCSXhvQmtvMVorcnp2U3B4MUpJcThiQkpmUFFFb0dhNi9DUm5hM04yU01I?=
 =?utf-8?B?QS9tbU83ek05ZktTaUFLTWpDU2JpcGdBU0xHMXhVU1NkOHRsdFZ1ZVdWemlR?=
 =?utf-8?B?a2E2VEJzYUNic1R6bXN3bzZ3bGlpbkVuN2M0LzBXS3J0bzFPampPeXVlQXc5?=
 =?utf-8?B?bVJiUWZYdHgwd1gvYXdEUTdaZTV5N2xqNHFwKzQ1VUQ3cDlHSlBQZGJFYzlD?=
 =?utf-8?B?U3VOMEw5VGhlVWVhdnREQTVPYk14LzFGK0VQV3RTL1NESTVxSnlhWFFSd3FM?=
 =?utf-8?B?bEg2SGVpRmsrZGVHOWlxT0ZPclAxLzFzS1ZTaUthWEl5VVJCRkROU012Y1RD?=
 =?utf-8?B?S0lrMUVSTW14QXo3eFZHSU1VbEJpcmZDemsvYml6Vzl6WnZhRHZXSGYvTy9F?=
 =?utf-8?B?alZrU0tyalY2V0JYeXgyUXR5OVQrcHdaQngxNDg5aUdzcUFVYkE0SzNjanVq?=
 =?utf-8?B?WDVzRXIvSldHYzFIRnZZYjZwdGZNbVRpdU05ZTZ0dXU3dytvTlB6QlhSY1FR?=
 =?utf-8?B?aktrNGd3UnU3SW9SSld3OStTVEpXbG9wSFk1VlVlQ0NkOXlTT2ZsTkdhenI5?=
 =?utf-8?B?QXJjRnhyKzBKSW9WREJxK0hZcnA5QnpvVDYybGhBbTFxMHRIWGhVelV4YXM1?=
 =?utf-8?B?YnZvRlgrRVFMeGtkNmxUTkhIYlkySWJZT0tFZEpJdEI3RXFjSW1vRGxEOUd1?=
 =?utf-8?B?QTRtRk51SnNoR1B4MHlaeG1RbmM1eFJHZWZvNzVyeGRabkxzSm5iV21mYy83?=
 =?utf-8?B?UmE3ekNFTVBPUHZYSndpWHVRUUFFT1AxZjZSc2hWRWxJamE2QkFnU3B5WSt6?=
 =?utf-8?B?NSt2ZkJOMWVMaHpIM2lEMWN6MW1qTlk5NjhCY1JhSVJWczJuSlJvWkJUWUFy?=
 =?utf-8?B?bFB4MGxyM25uaUR0UlZDUmpIWVppeUxzejFOalFqaE9sOUQ4emRzU3BnUXha?=
 =?utf-8?B?cUEyUi9wbEovYi9MRzdXREh6TDRwWlV6T1RBSTcwTjFoWHowTDdRU3hhdmNO?=
 =?utf-8?B?a2dYN3ZLR0dDQUVTc1R2d0gwdklWTG9oeGhSZnNMbEVvbzloTnVFMExxSHBJ?=
 =?utf-8?B?bk9ybDU2UGl1SDk3RGl0NDBjMUVpOUlwR2txMCtFbzJydTllL004ZFhHN3N3?=
 =?utf-8?B?NXA3NDh2a0cxbTgrYklTeXFFS29hMSs4anZoTk45cHREblhYd2JOU2JWb2lo?=
 =?utf-8?B?aXo0MXlkdkJzUEdPVGk4ZFVVelJrQzFGd05oSGNUY2lmVDgyeDEvbU1uOGda?=
 =?utf-8?B?cTVOcmtWL3ZuQ3g2ZWJrQ2Y2eE1VYlBGVTg4Rjh2M3Q3VnJyMkxaQVpGTEZq?=
 =?utf-8?B?d2poNVJ1dWpjV2wvaDE0eEk2NEhvVHJpa25RSXMwSmoyUXI2UmNvem5ieUR4?=
 =?utf-8?B?SzlLUnFBWjEzM3Q1dENNUVB1YjRTWHR2OUZmZmZQSTFJNFBadjVudC9SdW1k?=
 =?utf-8?B?SkliMG1KYmhnRlhxUnBoVldlaUdlYXlGTFAwVnp1ZkN4TTFsMFZIaDczR0hM?=
 =?utf-8?Q?yJXa6SWKIGaDcGLVS8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d45f9603-4381-4ef0-2f25-08df4f965538
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB7771.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:32:00.5179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PLpmASCYMxzqQbwOaHf2llYV2FvMYnrtOHVI4cMLhdJoLgGaCyLP2v1UkeOsbwEH2I0Xn3Le20o4737wMX0OGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9088

>>> +			bitmap is built before the command line is parsed and
>>> +			does not follow mem=, so memory that is no longer in
>>> +			the memory map may still be accepted.
>> Do we need the details about the unaccepted bitmap in the user facing docs?
>>
> I don't think so.
>
> Could we just document that things like mem= and memmap= are best effort and
> may break the mutual consistency of the various memory descriptions provided
> by the platform firmware?

Sure, sounds good.

Sending v2.

Best regards,

Pankaj

