Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797336104;
	b=m2jpGpDSBkbHIwztXmQ2nMXPtc+dnTjFSoG7n4f67AZA5i9QERqtyqD0/M5jbBRYX7Oi
	 wjSUKQbI7isx3gpbcHXzIaoKoW5Xr3nXGghQhH4/2rcnjWmA/4rqpGkIx9LAnOHhYhIeB
	 IBud1EmrfiVoQGFP4TNTLMqss8HYbRFZ9ecJcObDdLyd9k0IU0WWfl6but7aLDn/e7bwb
	 L4NFvgTsKpdyjSEzjCAgj1UvIkPMPzL1N4lUR6K0Lu50o7Zq7csDkYduDeYOria5yRMPK
	 h+5/VaIQRsOn+sZYZsW76a1IeUT4joITPPuBL1MaYAzrhtjQyLWs388S9ykNbGwbr0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336104;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IyG+3gTcDahrTMfXiIlNZP0R1uTuhWrUKRsRJ06mX3k=;
	b=k+3IVDKOsSTE5A1Sx9dzQR7DpY65veRbgvZ4k5+A+U6JHS8ks/IjC79axTAvdOiFM2hT
	 qjiOhfLbvhhX9F6+qXJaDWCOff0WdI32VjEf9cyltHFHFurSuXgbw6cfYfAyZMEkZ85/q
	 yReDYxWzjQlOFrMlmTh79q8uq1Vcolno55mzJy4xKP4vHDOPInbRnvn6fpRbGPEjUMhmG
	 M1fUh10z5IsLt51jwWWrzwoUDGkx7gelfJiZYicc3y2k+kcUVPD7QCi+YcwmmkhARlcfW
	 5TLNcCvsSsRhSnBgTHbJ3Y29awB7floaBRTC1KBvLTitYotf6ORaCC6AiHpRm0VD7nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=R8hAxSHR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.92
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020092.outbound.protection.outlook.com [52.101.84.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFB9606A31F
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 12:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=R8hAxSHR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dFkSvq9WAtJ78ov7rxR0UXqWJTBQq578UA0W6OKMYzKPj8RkMDxkqCwdm9B+xmm8mdM/e3Qc0qFXsQeSJYnRNKifxqC0r44todCVExFGo7K04i0ythICprlBP7how+PBPt8j8gwENm/YOPk/cd05p2cuX4vAltMBaQrIMX+2C+fcDh3ptaZaL01PCp0+BOQMFF1LG3GwXNzzKF9z1Yp22/FshvOHJWBE1p9CSO6DQkyDa9y3DHarViklFmLGpTNsYs8pxr838eplMo6OLMF0L4hO/YbG1qsnwtsssrwtQz5+++I2mPH0hbeJK03076wE/iPf8Tvp+O+4rPqcGUj48A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IyG+3gTcDahrTMfXiIlNZP0R1uTuhWrUKRsRJ06mX3k=;
 b=ftSx304Xxq+gPGS06EowVjeEUtXmEID8fcGknM68IZWbcI3UlNYzpAZ8SEWJAwnKF7RHavbavp0rVLlNnx1RQTES4PtwVu5yZ1OvvgZnE2f1+nOTtMc0l/HOdnjHrwCwDwQeq9SsSBfzzXWLsiBnzwlgbVzzFNHQCTkccoFwTnG6eGE2Tew9s7FQB6HM6uUskQWQQc+iWZFW87G2xrNV3boW4iKod52rN6QnSwxZJUZUtdRCzccDy3YQxPK7i895Bzjpo0Iu49QohHfqMrhGz2amgM5ga9VsRPFVdvnYkhFIyfz8NrpTAYAG0yL7D+zm3qzMNQu45dAGDcYAxOGIhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IyG+3gTcDahrTMfXiIlNZP0R1uTuhWrUKRsRJ06mX3k=;
 b=R8hAxSHR6MP763l8/rxkWA1Jgks7MknUdqfQedTqfzVNi5SvD5/weq0c9ZUeZdxTthduf6azjo+92Oruj/Zxra4OnphtlARHY3QQHlNXCibImp7/YKPEJt7x5rNONkLhSf1fPtA9L6Imlar/15joTuzr62/WcESVlKar+UnJ9NxKm9Sgo0SN0rBttT9iJhQAnRzqQRUWzF210hTDtXUpNcdNuuNgLneYxmyhCJPS9ot7m2fnnKOMltXNNcQivfS8Y0JRnTp6JsBE8WabrGTxE/ZfnqTjF4h2jvdjbNIxKZ/dUPLx6SAVZ5heSeNLsIZYxEUSWLi/xRFiQz6U8lDpvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by AM8PR08MB5620.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:01:40 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:01:40 +0000
Message-ID: <f3f1e215-df09-4610-89d4-169db87a6667@virtuozzo.com>
Date: Tue, 15 Dec 2026 13:01:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] dm era: a metadata device that never comes back
To: "Denis V. Lunev" <den@openvz.org>, agk@redhat.com, snitzer@kernel.org,
 mpatocka@redhat.com, dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com, thornber@redhat.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261130182704.2728591-1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0019.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34e::17) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|AM8PR08MB5620:EE_
X-MS-PublicTrafficType: Email
client-request-id: e1d6d754-e4aa-4357-b2ac-e1a110552dba
request-id: c439fa79-9e55-46d7-e337-08df5aa32db1
X-MS-Office365-Filtering-Correlation-Id: c439fa79-9e55-46d7-e337-08df5aa32db1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|376014|1800799024|366016|22082099003|18002099003|261026140227099003|261028144727099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261102123227099003|261026135527099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	rB/bB3tCnXFIDKIeaOmtNLzk/BbNmxP9ighjJmiRzUD6sIsWhQKj2QCpsAhatypCJUL6PO//x+ygh4Rc+aRGcyxgqnXuX+luohb2MZaeZZLIRKFnp5L6hsUbHhSbNawMSHd7zgKLI9zIvmKGq1tcaA0UB34zJ0eULCWDMyblyxTjWe/LpZfbgA9Y4sVTedpWWaXTMaWm8JUc0hGlCYGwym1bNjycBrbI2VDV9eLa0xGxBdXhEQDthiyWqC5JmcxXS+OZy+EkD5+2lwnnF95+zJIbHAD6WO7iLcZVM4gnx7BxujTlYNP70ZI4S/linbpM2kJrnqbYsOK1e2HstZyEICzXYObl6zT8tRm7aLMnHD4xxZHA4OFzzphCh6itum5Y6vfgK/jTjEa33v3JNos4nJ3xKL3OSQTeOA8GRgkfw5C+rLODcC+9z8WEv4LON6hoEC5OkmnfkVp8jAq8p9cGcXA00xWJjFnKOzckIb+qOY1vPH0ywzu3yyOB0Qgr6MqbsYpfWRlbidD10r8QqTk70ettwvspG3O/k4swOBGQfK4HCB69tMsdHzVRnMfNRki+p79PMcLi1xdcblHNMH8ioyqLVizvH7xZwEM3nIJGfwXWV4C+kEuAcyNlghwytcKO
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026135527099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UHVQMWN4Q1owV25tNjQ1STBsM0phZDI1MGRUQTUxNmUzaERHNkVoSW1ITlB5?=
 =?utf-8?B?VFZRNm9idGZsMFhCdG50K1dGS05lbU9xMjJhbWFudGJmb3VFWVl6OWMzNXdE?=
 =?utf-8?B?d2ZXckpxTjBNbkF6TnAvUjBkbFA1YnljcE1LYS9KOFRuNFNhaGpXOVVmMm9O?=
 =?utf-8?B?UmRXNmVFUEQ5YjNyNERKRnVISGZBSzVMZDdVTERVU1dJQTJtVDlBTGRqT3dU?=
 =?utf-8?B?bXJqaXNHejlNRjhrTGM3Z3U1NVlkWmZVWG5PTjJsQjBpOHV4a3NZSmJtWWhs?=
 =?utf-8?B?VWxEQXljOXlQbFNCUDlkWnF5M2tnRS9sS3lKSDNoZklEc3prRTZrMVNwWmdJ?=
 =?utf-8?B?ZlhFR0ViZzFPQzRIdGxERmpURlcyNDVDWFByQ1VWc1l1YUxVZ3o3NnppVnR3?=
 =?utf-8?B?ZHVKWmRKN3BjYkt0ZjRGMXFKOXM2T3ZBUHlic01TeTFvd3E3K2FpZlluYW5w?=
 =?utf-8?B?TXQzZU9MbTNEOVNXSkxIOG40am1XNkRlam1SV0dJVzM5bEFCMCszZEl0ejA0?=
 =?utf-8?B?SlpJM2kyY1ZCbkJkdmhTRWZTQ21sVGlCYXFHQXRyRjBaQXMyQ0JneWE3VUVM?=
 =?utf-8?B?YWprbFkzZ2cxTUYxTDBKVy83dkVUZC9zVmhGcENlTWlUazlvelhvdldidit5?=
 =?utf-8?B?U3hMb2ljTEVBTTV4SlRxdFJscHBNbTJWNmI1RnFWWVR3WnA0aVBtTC8xVmdq?=
 =?utf-8?B?amJXbzE0SjIxcjlvSlNBNzVuWnEzVkl4dlFXanppQzhITjB0cnJ1R1ozQXFC?=
 =?utf-8?B?WnRnbHkvZ2pMUVpHM0RhdDYxaVpUNTRvS00zc2ZEcVBiVVRJeVgwYkU0T2to?=
 =?utf-8?B?QXRhbmUvTFUzSjF5M05vcFF0cjIyWnpaT2pqRDZyWXZHcUFCeVVjM3gxLzZy?=
 =?utf-8?B?YVA0ZkdUcm93K2ppMVEwY1lrMllMSml2eStNVnY1UWhFUHJnc2IraWV1emxh?=
 =?utf-8?B?LzNMZkFBR0prZThkZEhyZjRZWHhxcVZLdmk1d21aVVVXQ0p0cVYrVENmTTFi?=
 =?utf-8?B?WlV4eVVFVDgrUzMxbFphNWtGVUUrenF5SkRTZWVVWUgxZHJSZnJGRzV1OWpn?=
 =?utf-8?B?cFNBSE5od0NWOERoT0xpaUpUMWlBaGhlQ2dhVHFsaExSRDl2QlFNZkdPZFpB?=
 =?utf-8?B?alh0eGVIek1qRU5qczlpTk5zMHNSdGxQcWxoRnhKdnpUSUNFQTJKZFJCcTYy?=
 =?utf-8?B?Z2JFY0FBVVR2NmZtU3pjMStVMnA2bEh1dk5iQ1ZpK000STRQVW53OTREaUwy?=
 =?utf-8?B?YkNuejRkc2RVK2hlcUplUWQ1eXJFQkx2T0NGb0VpaEZ0akMwaXlTb2FjN2hW?=
 =?utf-8?B?dHU0S0VVMkE3M25NSWIvT0g3ZXk1NExHUzcwQW15S3YrYlJxSFU3NWxrMmxh?=
 =?utf-8?B?ZU5Yc3ZxbG9OMmtqUXd4MUNqRDBZUXNpR1drRzRSQllyM0dDUzlGWXRVbVYv?=
 =?utf-8?B?cXlQWmZ1eGdyRit2SjVtdkNET0tkU0ZqSkpXa2VSdWZ4Ti8ybW4xRE82Umd3?=
 =?utf-8?B?bXNrMkxWSm9sK2xJNlc0YTZCdVJPQzZ1Zjl1Uk1xcy9MM3ExUmhmN0tPNkNQ?=
 =?utf-8?B?dW43WFpnY01VYmhiZlRaWThvOThIQ1Ara1dYb3h0R3VpY3U1L0JOSVN4Zjhj?=
 =?utf-8?B?Wnc4OFdGa05jKzNxSDMydkpaUG9RSHRJTkhDUklZMTdLTllIOHFlU25NRHdC?=
 =?utf-8?B?Y2phTWhuRVlicXQyS2JsSFhOdEkrRVlKazQ3M1k0dzFwa3dHQmFsLzVLVEtp?=
 =?utf-8?B?a25nMTdZVmMreFBLdmpmdXZoZURaSzV0SW9oenp4VVNUeCtRcFlzRU8rQmh5?=
 =?utf-8?B?eHVyWVd0WWJRbTQrWUtvZU9mOWJMTVUzZXkvclplcDNxUnJVd21odU9ObE4v?=
 =?utf-8?B?MEtnTWloVHBBK2tIK1U0UGEza1p1d3BTQ3BvNE9aZWZ5dzY5Uy9oR2FOdWJv?=
 =?utf-8?B?cGpsMGNaZjJSbUcvNEY2UGNiUnlqdUZYWHdtYmRCWmNzZjJxMW0zZTdPMmdL?=
 =?utf-8?B?NnpTZ2llSUF2OHF2alEyUUNWT2pXQjlhZDNRMWk3QktHOFFlYXRMd200WnhV?=
 =?utf-8?B?UHZ1ZkhVcUhMMmdNcXpJRlJhK3NmTjJmYVNMVExXcC9UWmpmMzZ1NFlVOGc1?=
 =?utf-8?B?RU1mcHdUTXZWaG9kL2hlaFU4RnBmR2NQcHl3RnBDMG1xZzEwTjF0bGFjc1Br?=
 =?utf-8?B?OTlRRGJTVU9EZVhENVVEWGREb2o0UWxYVktkNndsT3lXcE4vUmlZNHhQd1A2?=
 =?utf-8?B?SFNqdmkzUEM2NVQvL01sQnR6cUI4U2NMUmpzc3JIY3BESXkrQjg2SkZtUWJY?=
 =?utf-8?B?RXNENlk3QnQvczVYcXBQNlVsSE1Id296TkFWUFh2VmwvUlZyNFdqcFQ3RStM?=
 =?utf-8?Q?oZg8A4kA/fQaha7NcUJkda0b+laOhrfRdZfmE3uVnx6Fs?=
X-MS-Exchange-AntiSpam-MessageData-1: CfWzfYLnwIgefw==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c439fa79-9e55-46d7-e337-08df5aa32db1
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:01:40.3793
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9I8RRwFOVLoU+KQz4wqWH1NpBHKDZ2wiGy9oGxDnMe256X42yzPQoLnv9kxmNsB7sqGaZyEJSOTFtJZds8ODsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5620

On 11/30/26 19:27, Denis V. Lunev wrote:
> This email originated from an IP that might not be authorized by the domain it was sent from.
> Do not click links or open attachments unless it is an email you expected to receive.
> We move running containers between machines without restarting them,
> and their block volumes travel with them, so dm-era tells us which
> blocks changed between copy passes.
>
> About one move in three ended with the volume dead rather than moved:
> the metadata broke, every commit after it failed, the target reported
> "era Error", and the writes it tracked began to fail, which takes the
> workload's filesystem read-only. Rebuilding the device recovers the
> tracking, not the filesystem.
>
> Three unrelated causes, all of which the kernel log blames on the
> space map, which is the victim. Two need no bad luck: multipathd asks
> every target that appears for its status, so one is asked exactly
> while it resumes, and again while it suspends. The third is older and
> wider - a transient read failure in the persistent-data library leaves
> the space map short, and the next commit makes that permanent. dm-thin
> and dm-cache reach it too, where it costs a transaction rather than the
> device, because they can abort and dm-era cannot.
>
> Each patch is reproduced on a kernel whose only modification is the fix
> under test. Patch 3 must not be backported before patch 2, nor before
> cca2c6aebe86, where the resize goes through the worker the two would
> refuse.
>
> v2: https://lore.kernel.org/dm-devel/20261124122601.436965-1-den@openvz.org/
> v1: https://lore.kernel.org/dm-devel/20261118110239.2910290-1-den@openvz.org/
>
> Changes since v2:
>
>  - patch 1 releases the block allocated for the copy on the paths that
>    fail, which v2 left leaked. v2 argued that releasing it is wrong
>    while the space map is in bootstrap mode, where blocks are handed
>    out without a count to decrement. That was wrong: sm_ll_extend()
>    calls dm_tm_new_block() in exactly that mode, and its error path
>    already decrements the block it allocated, so the two neighbours
>    differed for no reason. Reported by the Sashiko AI review.
>  - the unwind label that takes the original's reference back is named
>    for what it does rather than for releasing one.
>
> Changes since v1:
>
>  - patch 1 no longer moves the decrement past the copy. Holding the
>    copy's write lock across dm_sm_dec_block() raises the number of
>    blocks one task holds, because the decrement starts by shadowing a
>    bitmap block of its own, and the targets size their dm-bufio reserve
>    for the peak without that.
>
> Denis V. Lunev (3):
>   dm persistent data: put back the reference a failed shadow dropped
>   dm era: refuse metadata rpcs once the target is suspended
>   dm era: construct the target suspended
>
>  drivers/md/dm-era-target.c                          | 10 +++++++++-
>  drivers/md/persistent-data/dm-transaction-manager.c | 13 ++++++++++---
>  2 files changed, 19 insertions(+), 4 deletions(-)
>
ping
