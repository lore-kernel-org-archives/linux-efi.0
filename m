Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382790;
	b=5SW16Tg99ngHmkJphj7zRSfQbbYf+Ox5Ki1zbgqUJkmYB9271wcaxyqIyDgYlVjClHnO
	 pMdmEE5QgLAUZiNw5tJlBqR0U9QfllQLRTwDCzEx+/f1UTCvUM24K34lMhYaNoDCVweJq
	 yCtxjoY4Yu3sawD2p7DX4WBN89p6zZ+RBrLZlOQQmZsEU82DZZhsWPRKODsIfUdsBE2rU
	 Or5ypJQB0+aiatW5jVYCbuVgn/hdwHxBVbM7CEM+DAwroxGB6uYyvTBBvMiiK9V+7xlDQ
	 vvM7qma962Exzf2GNEJ0XxxJP1vNQsQwwPGR0ykyGRLWjYtM3lON2yl46ci70CWxvJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382790;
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
	bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
	b=GD15xlcqgm75ILlsok/KGvQdXyl8VgGQaw8JMCR34DdJCjrCIiBvCGZToxuhUJ0YHDbq
	 r41sdtNeQaw3R8yig9NSgJGuBQnx2+g197XxfffPzVSHHjSQDWs5chjUdGG57rg7Pk4Cg
	 Pdk7HEzjInnPmP8BEfKHsox2KOcO5IYrOxoIYzBpov7wufwIYq0mGiMrmK2iPIDcM6l0S
	 DSnRi5g0bYac7m3wWIqHKEtqQrukORHEHeTUGzl0zpXxlbqMm+lH2cBVse1mP3yPVLzvW
	 KltX1Wybz4+ZujTjiW5CvkUx6rf68mj9CSLOEATOrliTIgH3+B/VBvggLYpPwtYE6Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uMwOzkZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.68
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013068.outbound.protection.outlook.com [40.93.196.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB4E606A32D;
	Fri,  4 Dec 2026 11:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uMwOzkZj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WiZ6yyLaNqr2tSaU2mqKoQWO4S572VaCCWgZSw+c0Jm+Jh3ymrbhaLfr5jRF1m8vywcqZg6y6K1+je3qDK1MwlIl7iZxpYxV+NESU4RpcA2GMlXODscBSptzm1DvxjHHTGwok8hjr7k3vuHiodOgbFsGfRbwLicj65LU1zX/01IsTsLW8EmE8k8Uldqhxx0R+oD6CeSFTfysSRNNO330muV0UGZhWWdxozPskKCbIagWKMX94bdb6iTnNtnD6qy6Ey0f1mAytpAbeb4/l5NbhachKnB1imangXIXkMsYl0/GE43nmD0N7gsOAUQcNok0rISOkV60N8CvFV4EQB5K+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
 b=wyPaZhtvIPgnr0KtVaWle2rR2mfA+SXvUoIV6vrs3xg9PepJKlpqWmhQRFKQYnLcjQt8gSHlOFNJ3idYdjBzFIyCznYiS0Cp8VzFvrZVZqud6RCNQOLNqK52h2qMDuWeTtYbWDzys6/Wk/L3ytx55udiYmaOwN5HhwK3A6n5PKzEGqu643AD6rCxNMpiMls+dTJgYpqmKAH4PHGdEHxV4MoDPJB+GzqJXi8VHTLw/FfytioFdXwV2R/S26Af/6N9Wb8JU8Da4VaNwSGCP3jBKkbNd3CcFfj3tRfHWjLGqH4eXpLySlceVWIsPo5+Yp2lg3MubviZm7wuPZmI59xVCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
 b=uMwOzkZjLa0zqAKXaDGowQz7pYLkJ6RqPYlftfIf1WJVKxV/S64RwoPmlRxu7F60uALnsfmObCpTl32mY/GlvXoNtm5472/R45C+xvtf7XCFpVClSRCu46dAFNcMuQT4172hZpMxkp5j73FpMuNew53KpVC0VyK/+tGgPXwWMa4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by SJ0PR12MB8165.namprd12.prod.outlook.com
 (2603:10b6:a03:4e4::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:13:06 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:13:06 +0000
Message-ID: <fe202c01-d6b2-4095-bd38-7f48ee81be6c@amd.com>
Date: Fri, 4 Dec 2026 12:13:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Dave Hansen <dave.hansen@intel.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 rdunlap@infradead.org, linux-doc@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0416.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::19) To IA3SPR01MB72172.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a3a09559-d227-4fef-bba5-08df51f7923b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	l3klif1Kk8BN4tuKrPuJ8ds6cb2LXysQC8lQvt6kcdkwS9geqgqyev66dZt7EqMs9dVCSnQbwGfeKD4y8qmZpxh2/+L9f8iTxotNBUB46BwCx9NFGO+xJe1S5+8lXXGCOvloza01caxqSZ4hKZNzc6XsFV3C8mWtFrYIWQ93RAxdgISzaTboSfngxtTbJp+I9z3ES/1I3/JMdwBRVSjJO1bMPVKbRyz3kR4yP/70D27ZyuN7RMhgXciR3RziSzLGQ2unnhjJNrFix/51OV+D3907Fsscxu9ye9omifMa24iqnBE2hK/66PPt0VbeDhbXcxsvMKNiJlsfxn2TZh1A06haIDrNrupEw/CRraLZkXHJBPL1PcInPCefgPLvFhJ/xFyETciIOvRZ8zTCy2GpW9Lq5ZwL8Ptyv7aC7TKKvvyoO1bsriOzEKHlrejjV3Kh9zIt0S0YJ6J8N/sHJ7/M3RBo3cvG/jAI3kE3bTJFmXNh3/l+ZMkr5w32kdiPJGl3zqHUt7aM3oHAuMhqw0RKDPJV31XqFoNA/5QbVkCq1+J4VAXAxdRP1/aial8Nkp2xl1h/YNUCG6tPl4OCah6mSJ+ug2+rjG6qTqdaxUUFgzLsQHPv25Lhz93BIgZxXw279tDML1G0sv/YxOtW5uDBcw3mZf0mhf5c2pTxivki+RM3vU7mHbc8N8fZZr2VmcusP8PDVnGVhgRX7uo9/CllYQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUFHdC8wVzhkZWRoOEM2Rko4UjdYZFM1ZzBhb2VSczhmSTRlcHNjK2c2Yndr?=
 =?utf-8?B?MDRHaUNudzhIWHQrdlVXdlg0U2o2ei9PNGxQay9DRzFiMmJYcFRqdm0wNXJz?=
 =?utf-8?B?UXkvS0RLSmVDVFlyVzh4RHFuZ3BlTXh4aVFXK2Q1NEdtbmsrRTRKMDEyblJZ?=
 =?utf-8?B?SllQdTJrTU04MWRXS2o3S0UrUjgyOGN5Q1R2Tm1HcUZnb2VCQk5JL0pLVnlO?=
 =?utf-8?B?NHltbkJKd1dHamY4Z1B5L2svaEZKTHUyYmp6cjE3NUQ4MVJ4R3hlOC9SNUNI?=
 =?utf-8?B?RnVvRHVsSmpKVDRUNjNmTzl0RXJ3T0tibWRsWVJPNThzK3dqc3RmNkJNWnk2?=
 =?utf-8?B?R0RVbVJCaEVYdFltUmtNNjlTU0RBWGwwUXRCR0F6Qzg0ckhwazdRZjhYSG9o?=
 =?utf-8?B?OTJ1TkZmKytWR05CKzVhQkg5aW0ra0s5cDZ1WEs3QzBFWWhBczg4aCtUUmtz?=
 =?utf-8?B?dlVTTUxadTh3VEtGd0syYnhJRTZDc2hibDBWMFdUdDZkUTN5SXI1UE1lc04y?=
 =?utf-8?B?UENqU1BsZ21ZUzFROXhwTktoSHBSWk0wRUVoOEV6OUJUbUxQbFpSZVduOWFS?=
 =?utf-8?B?VFlYdzdFTUliRUFVbFUxdDhSa05nV29FcFBkK0R6bDZvbDlNTDJ4bHU5WnB6?=
 =?utf-8?B?VFZlank2aFB6ZDRVY0VBdVpsMTRjcnVlUDMyQlhjek1yWlUxYmhNZE01YnBj?=
 =?utf-8?B?Mjk0NktqZW96VHBra2RDSmNKVlBYK1BScmdqeE9QalZrZW5CcGt3WVNIY0tP?=
 =?utf-8?B?SVpONkJSOW1QRUkrZ2RRbDZoakRBUEl6UUV2RUROUzhVUUJ2RE82cDNLSTNV?=
 =?utf-8?B?RklubG9ERU9kVnJmT2pOc09KRTN3V3dmY2g1NGk2dWlxRkVzT2NxNHNqV0ZR?=
 =?utf-8?B?eGMrNXBaWjVhZmNON3lNcXFQNVJQOGpNd0pibC9JNzRNR3ovSStSWFdoVWF3?=
 =?utf-8?B?YlJYM0ZlWFBTT2h2eEY2TUYvWCtoMms4MGZITUNZc0pQcktHbFlvWUd0WDdr?=
 =?utf-8?B?TjdZWitiQ3dWQTNRcFFnTkhCTDZ5ZUFMeU1veWhFMzU1VlpNNXBEbHRQd2Ix?=
 =?utf-8?B?ZVNNd2NzNEJEMGROK1kwT2ZWTXh6Nm01eDJVQlhoQ2JSTEhTSUxPbzgzU2dy?=
 =?utf-8?B?ak1objBIYXN2WUorVWNnZUZERHZiUU5QUk00c2xIcTF3Rk5WT2QrZ1hjM1Qz?=
 =?utf-8?B?UXltZEpNYWpHQWxzMjdLaVpZelFYaUthYVdlNzVZR2x0T2VPR1pFN1pJWTFD?=
 =?utf-8?B?TnVmSEdTNDFJaEJQdVdZVEgrTVJRM1VJTW04cjJ1NG9PZnZJUk1tQnVKeTJW?=
 =?utf-8?B?QnNiQUtyNXN1RllXcWxpcnUrWlZEZVE1cFRKQnF6TUgyRndVMDhOL1dwSTRI?=
 =?utf-8?B?YldVWFJleDJOM3BSTEdJUTJrOGZFaEE5K1ZKZlV0VEJlVjF4MkRSNjZ4U2dW?=
 =?utf-8?B?TVdQTU10Z3oraFVUUThLU2tCQWxxcEZtVGw2MlJxQjNGUGV2b1VYZWJPZ3BM?=
 =?utf-8?B?WEc1RUJwN3BjbzUzLzJJQS93SU5Ya0hidHp5M0ROVE1BWCtudVhVT1NxRnU4?=
 =?utf-8?B?bHdFQllHd2FBeWxML3V1VmJJaTFXdDRiN0dvRXVpT0l4a3p1Z0ZPeFdySHVm?=
 =?utf-8?B?N2psWDRsV29FMmlrTHIwNjZySlV1Qzg4ZCtKQVhscmFFQ085WWNldkZyZnpO?=
 =?utf-8?B?aWtzSkRmNS90VXBTdUI2bUl0MHFtcGNaRWJlZTJueFJtM0xOQVQ4UGlJelBw?=
 =?utf-8?B?ZFM3Y21IM1RoTXZxT0l2QzZnRHkzeFNOdXh1NFd3ZW02RjZVK0UweGxQYXBi?=
 =?utf-8?B?WVQ2QlM5VjhQaXZCaGQ5M2gzMTJPZ2dWTTEvdG5CWnBKNmJEVGtjOGk5ZXJw?=
 =?utf-8?B?OUJhSGZmRmVVYjdxMEliblkwN2RoOStHZ3dyZGRjVENIcHJPS1p6bXR2Znl5?=
 =?utf-8?B?VXVLcnZZSzd5dFlsa2pvZ1Z5V1IvSWlpYXBoUk4vdEZLQVk3RlBsVC9oMkhX?=
 =?utf-8?B?dkNuOEhsUldhZnFhOXphNFhtRmt3dG1tS0lTVytMNEtoL0pSKytMVHNxaGJk?=
 =?utf-8?B?K3E3ZTVBcFpjLzR4V1JEQmV4MkRnbUhlSlVnUjhGQVBQZEo0dGJhajVYOERK?=
 =?utf-8?B?SUZwRGtkMnBlQUFsVnN6OHlxQ0ZsZnJmTlV6bWZzVmxTSGwrWUFZMmY5enhS?=
 =?utf-8?B?Z3ZRYzdBM055M2hPaGx5Y2FiaENNdjdNbmNNSFcraW5lWFROZFg5Qm1qa090?=
 =?utf-8?B?WkZVYXhaMXpSbEhNczRoYjlZbHVqWWRPTndwSlJxeUY3UFR4M2xuRnY5eXEx?=
 =?utf-8?Q?TD9CSiNBIvA9UCs9in?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3a09559-d227-4fef-bba5-08df51f7923b
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:13:06.2556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4snonYmoaGkQKMxaHB8voJnLLthCuHiUpsGrPGN/GiDW4mBRSknKar6M5sJCpL8fT0Z3hVksOh5n0ZSin63fzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8165


>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
> I'm not sure folks are going to know what "mutual consistency" means.
> *I'm* not sure what it means.
>
> Why don't we just say it can and will break things and stop there? If
> folks want to know more details, they have git blame and the changelog.

Sent v3 with this wording to provide a clear warning to users.

Best regards,
Pankaj

